package main

import (
	"encoding/json"
	"log"
	"net/http"
	"os"
	"os/exec"
	"strings"
)

func getCommitSHA() (string, error) {
	out, err := exec.Command("git", "rev-parse", "HEAD").Output()
	if err != nil {
		return "", err
	}
	return strings.TrimSpace(string(out)), nil
}

func versionHandler(w http.ResponseWriter, r *http.Request) {
	sha, err := getCommitSHA()
	if err != nil {
		http.Error(w, `{"error":"failed to get commit SHA"}`, http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(map[string]string{"version": sha})
}

func main() {
	http.HandleFunc("/version", versionHandler)
	addr := ":8080"
	if port := os.Getenv("PORT"); port != "" {
		addr = ":" + port
	}
	println("Server listening on", addr)
	log.Fatal(http.ListenAndServe(addr, nil))
}

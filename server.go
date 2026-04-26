package main

import (
	"fmt"
	"net/http"
)

func main() {
	http.HandleFunc("/healthz", healthzHandler)
	fmt.Println("Server listening on :8080")
	if err := http.ListenAndServe(":8080", nil); err != nil {
		fmt.Printf("Server error: %v\n", err)
	}
}

// healthzHandler responds with 200 OK and body "ok".
func healthzHandler(w http.ResponseWriter, r *http.Request) {
	w.WriteHeader(http.StatusOK)
	w.Write([]byte("ok"))
}

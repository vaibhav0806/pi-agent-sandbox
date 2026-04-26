package main

import (
	"fmt"
	"net/http"
)

func main() {
	http.HandleFunc("/healthz", healthzHandler)
	http.ListenAndServe(":8080", nil)
}

func healthzHandler(w http.ResponseWriter, r *http.Request) {
	w.WriteHeader(http.StatusOK)
	fmt.Fprint(w, "ok")
}

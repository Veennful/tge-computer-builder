package main

import (
	_ "embed"
	"fmt"
	"net"
	"net/http"
	"os/exec"
	"runtime"
)

//go:embed app.html
var page []byte

// A fixed port keeps saved builds between launches.
const addr = "127.0.0.1:47831"

func open(url string) {
	var c *exec.Cmd
	switch runtime.GOOS {
	case "windows":
		c = exec.Command("rundll32", "url.dll,FileProtocolHandler", url)
	case "darwin":
		c = exec.Command("open", url)
	default:
		c = exec.Command("xdg-open", url)
	}
	if err := c.Start(); err != nil {
		fmt.Println("Open this address in your browser:", url)
	}
}

func main() {
	url := "http://" + addr
	l, err := net.Listen("tcp", addr)
	if err != nil {
		open(url) // most likely already running
		return
	}
	http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "text/html; charset=utf-8")
		w.Write(page)
	})
	fmt.Println("TGE Computer Builder is running at", url)
	fmt.Println("Close this window to quit.")
	open(url)
	fmt.Println(http.Serve(l, nil))
}


package main

import (
	"bufio"
	"fmt"
	"os"
)

const target = 4

func tampilkanPapan(papan [][]string, n int) {
	fmt.Println("\n===== TIC TAC TOE =====")

	fmt.Print("   ")
	for i := 0; i < n; i++ {
		fmt.Printf("%2d ", i+1)
	}
	fmt.Println()

	for i := 0; i < n; i++ {
		fmt.Printf("%2d ", i+1)
		for j := 0; j < n; j++ {
			fmt.Printf(" %s ", papan[i][j])
		}
		fmt.Println()
	}
	fmt.Println()
}

func cekMenang(papan [][]string, n int, simbol string) bool {
	arah := [][2]int{
		{0, 1},  // Horizontal
		{1, 0},  // Vertikal
		{1, 1},  // Diagonal kanan
		{1, -1}, // Diagonal kiri
	}

	for i := 0; i < n; i++ {
		for j := 0; j < n; j++ {
			if papan[i][j] != simbol {
				continue
			}

			for _, a := range arah {
				jumlah := 0

				for k := 0; k < target; k++ {
					baris := i + k*a[0]
					kolom := j + k*a[1]

					if baris < 0 || baris >= n ||
						kolom < 0 || kolom >= n {
						break
					}

					if papan[baris][kolom] == simbol {
						jumlah++
					} else {
						break
					}
				}

				if jumlah == target {
					return true
				}
			}
		}
	}

	return false
}

func papanPenuh(papan [][]string, n int) bool {
	for i := 0; i < n; i++ {
		for j := 0; j < n; j++ {
			if papan[i][j] == "." {
				return false
			}
		}
	}
	return true
}

func main() {
	reader := bufio.NewReader(os.Stdin)

	var n int

	fmt.Println("================================")
	fmt.Println("       GAME TIC TAC TOE")
	fmt.Println("================================")
	fmt.Println("Minimal ukuran papan adalah 4x4")
	fmt.Print("Masukkan ukuran papan: ")

	_, err := fmt.Fscan(reader, &n)

	if err != nil || n < 4 {
		fmt.Println("Ukuran papan tidak valid!")
		return
	}

	// Membuat papan permainan
	papan := make([][]string, n)

	for i := 0; i < n; i++ {
		papan[i] = make([]string, n)
		for j := 0; j < n; j++ {
			papan[i][j] = "."
		}
	}

	pemain := "X"

	for {
		tampilkanPapan(papan, n)

		var baris, kolom int

		fmt.Printf("Giliran pemain %s\n", pemain)
		fmt.Print("Masukkan baris dan kolom: ")

		_, err := fmt.Fscan(reader, &baris, &kolom)

		if err != nil {
			fmt.Println("Input harus berupa angka!")
			reader.ReadString('\n')
			continue
		}

		// Validasi posisi
		if baris < 1 || baris > n ||
			kolom < 1 || kolom > n {
			fmt.Println("Posisi di luar papan!")
			continue
		}

		if papan[baris-1][kolom-1] != "." {
			fmt.Println("Kotak sudah terisi!")
			continue
		}

		// Memasukkan simbol pemain
		papan[baris-1][kolom-1] = pemain

		// Memeriksa kemenangan
		if cekMenang(papan, n, pemain) {
			tampilkanPapan(papan, n)
			fmt.Printf("SELAMAT! PEMAIN %s MENANG!\n", pemain)
			break
		}

		// Memeriksa hasil seri
		if papanPenuh(papan, n) {
			tampilkanPapan(papan, n)
			fmt.Println("PERMAINAN SERI!")
			break
		}

		// Mengganti giliran pemain
		if pemain == "X" {
			pemain = "O"
		} else {
			pemain = "X"
		}
	}
}

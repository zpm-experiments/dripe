#include <fstream>
#include <iostream>
#include <sstream>
#include <string>

int main(int argc, char** argv) {
    std::string path = "/data/receipt.txt";
    if (argc > 1) {
        path = argv[1];
    }

    std::ifstream in(path.c_str());
    if (!in.is_open()) {
        std::cout << "receipt parser could not open file " << path << "\n";
        return 1;
    }

    std::string line;
    double total = 0.0;
    while (std::getline(in, line)) {
        // Legacy parser: takes the last token as amount without proper validation.
        std::istringstream ss(line);
        std::string token;
        while (ss >> token) {}
        try {
            total += std::stod(token);
        } catch (...) {
            // ignore bad rows silently
        }
    }

    std::cout << "legacy parsed total=" << total << "\n";
    return 0;
}

CC ?= gcc
PKG_CONFIG ?= pkg-config
CFLAGS ?= -Wall

SRC_DIR := src
BUILD_DIR := build/mastermind
TARGET := $(BUILD_DIR)/mastermind_game

# main.c includes controleur.c; it is a dependency, not a separate source.
SOURCES := $(addprefix $(SRC_DIR)/,main.c vue.c mastermind.c combinaison.c stat-essai.c)
HEADERS := $(wildcard $(SRC_DIR)/*.h)
GTK_CFLAGS = $(shell $(PKG_CONFIG) --cflags gtk+-3.0)
GTK_LIBS = $(shell $(PKG_CONFIG) --libs gtk+-3.0)

ASSETS := $(BUILD_DIR)/vue.css $(patsubst media/%.png,$(BUILD_DIR)/%.png,$(wildcard media/*.png))

.PHONY: programme compile clean

programme: compile
	cd $(BUILD_DIR) && ./mastermind_game

compile: $(TARGET) $(ASSETS)

$(TARGET): $(SOURCES) $(HEADERS) $(SRC_DIR)/controleur.c | $(BUILD_DIR)
	$(CC) $(CPPFLAGS) $(CFLAGS) $(GTK_CFLAGS) $(SOURCES) $(LDFLAGS) $(GTK_LIBS) $(LDLIBS) -o $@

$(BUILD_DIR):
	mkdir -p $@

$(BUILD_DIR)/vue.css: css/vue.css | $(BUILD_DIR)
	cp $< $@

$(BUILD_DIR)/%.png: media/%.png | $(BUILD_DIR)
	cp $< $@

clean:
	rm -rf $(BUILD_DIR)

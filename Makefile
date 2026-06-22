BINS := libSDLStretch.so
SRCS := SDL_audiocvt_creatures3.c SDLStretch.cpp
OBJS := $(addsuffix .o,$(basename $(SRCS)))

COMMON_FLAGS := -m32 -fPIC
CFLAGS ?= -O2
CFLAGS += $(COMMON_FLAGS) -Wall
CXXFLAGS ?= -O2
CXXFLAGS += $(COMMON_FLAGS) -std=c++98

all: $(BINS)

%.so: $(OBJS)
	$(LD) -m elf_i386 -shared -o $@ $^ $(LDFLAGS) --no-as-needed -l:libdl.so.2

clean:
	rm -f $(BINS) $(OBJS)

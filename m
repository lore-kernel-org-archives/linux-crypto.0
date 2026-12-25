Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160338;
	b=xfnvq1D+EmjGChPPQlLLoW01ZMGncNpxSqxxa/z2ETdOGT/Tu0EXCr0bntVMoVBGvrTw
	 l0rqS5Ujp+bebuY6rrc+IvZGhtA+uEBd2TcgiEx5JRGybo35EOtiSgnoBDOqKdR8QCUje
	 s8+CLX9Dgwa06sROcsOl1CFfritEnrreuHOl/ADY+1jHbN4SSAXIUe9fvpqXWS0rAtkgI
	 yestYP5WlQa4vgKzrINzPmYuqWzbVr5O/WSNbVs/ox7F30UW99eu2LwgghSUW9TIJyiOq
	 XXiFc3V59hplWFMs3NUii35EQkkHBJV28aluLe77y1AVVhqhKEFPyf2fW4UszLDDgyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0DucJQN7mWwB9Gu0TopWKmQHvcW6eHcK8aUEldYH1+A=;
	b=IvbvGMmj5ZIn2kXnadbfc46fHKY+A33NtyeILe8xo+Z+qNZJ/pV9DAh5v4NzoDrQQZJw
	 Aubx19i4PdO7xbIAyLe4TMqjjLQStkUvOwnzMdDSm71lsNcM3IPAnb+i/f4D36Xj1yCl7
	 FdNbCHmNFMA1pC+bZJ1//8/QqpXkFLdAwkq57rOx8vPdWugxSgKV9zurd9uQ6yQKzSP5x
	 7srssPpA8Ep18wv/Wa1gzw97MIOEOI2Lh3NH/QT2mo1EacH9aKPBE2oD6wYNyTl2CTz5O
	 dUYoyLKQDOr8yVwHaDbpEIABWezAPwBuOTz9FoHgIKK9WlNAxEuTqmTjZU8W/DQLxjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2ZbOTS2;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D57E606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 25 Dec 2026 00:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D57E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2ZbOTS2
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so22989765e9.0
        for <linux-crypto@vger.kernel.org>; Thu, 24 Dec 2026 16:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160337; x=1798765137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0DucJQN7mWwB9Gu0TopWKmQHvcW6eHcK8aUEldYH1+A=;
        b=j2ZbOTS2gEp2EAoZVqPtSVvORzwgX20QIQpQmgxkyn/czrK0OwJDGKHh83EA9ha8yW
         bnTUncdydSngR++9kVduV3DoEodsgVuEgfna4YySQKC7RwMbS5pVtVzA4vo7U+ad3VRp
         mnz28pO1leOysRq6AVOXW0rZu3OCvQ9fC4CO5hxEUUi4jGYjzY2n+IQeKsG/6KipB+88
         GszYxiFlN7HdCBUlNzuXXrGHKwqBEPrF8CgXpSlJUZxUPk7XtMvdrBquQwLE9gIKKjG8
         hxe4Z3HL3JkfOVLKhCYzTXedxgAfbczNnLmtSFC2JZ/u9eI91fBafjP8uoDUUBhxVFbZ
         2QXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160337; x=1798765137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0DucJQN7mWwB9Gu0TopWKmQHvcW6eHcK8aUEldYH1+A=;
        b=OCEJIHYH75Avw4+wO1VNnDfW1AyzGiQtVpzEp+Wx06gwYaIdqe/9cLHhlOorO+a8CG
         dRknpoCYrBP53TJ+kq58qnzZ5OltKxLGQxJE91vkigyFmMBDWi887fQ2qIh/HBj7HBnw
         YT7MZcuPiNEpOkjmeAbxAlWGNA5cizweHuoeBC6S8pdQ0Q/ePoBsLPh8MdfRJ6aBdtAn
         LPfW5RYfZkH4/hwvz1vzUP9L1cFIVbc6iLlnsGJFBW7TRDkrsctNMn+Tp0oBkrRPk/3j
         +g/3on8u3rTWacOsYJPEgHmMd5/EfO1TRYGReJFnJuu991vp3ouz5tqyNSdGY6MFtUup
         zkFQ==
X-Forwarded-Encrypted: i=1; AL+hErEcvQa5L9bBjsX6tgUnEOGTMHe0uierJbCVQwHBdBdf5Y5NuZjB3QgDZ921dDxKQpk69eFt5cFFwtKUZI4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmgm5q93grDU1eqmN8ZjOtTBtWdTkVjTKq73c27p+80VZ6R43G
	6nbnZFfg/Ta16OYnerYqNRMZyFhC2QbhCWTC8YiTsk+CWV+PoB6nQmgt
X-Gm-Gg: AZFdTZdaeZhtJPPeasBFZT8QcmEPdo2VIeK2NWm8cHznNHnGGZfPUiJIEdyOUtNd/n7
	0nZ/M5uQPRaVrl4YVuM3eBZVWQePosEFYvzKloMTtM3TWgwI9k6XJb6v5qEiTO6cH6WurukYAUe
	LLZnpNaW8zBd6jzSGAJ7olrVe9O+9ONpEzxLE8mo+iRVmRsL530JXdKCbOxvfNSGKf6LHBk5d6k
	Cka+/4Hqc0eHHkZYVJ5+oMORDGtUNO1Oixh/wSi+/tMi3luw2FaYY34/6Wpflid9yAFLhGGDgKz
	O980TwmhNSa1Q511xrm2gqKreD7G10NfPNwYK9jhhTD/PXjsDCOSDgxsDUYs7I2FT3ULRx4lO+l
	Po3TfFJ/Zl9BXeLggZiJaBOO6Olnq43vls97T+LmxptHuOPdqj+XbWspEG81wX/9gIBHWNPmvke
	1/XEFhfwrs+l1kOkOIL1cHYuu5wIfM4On7U9Ycv+DVIviHqWp9Kgav6y/PnCCEnQtXBt/nM2tCV
	agBxhYqLNqvaAFTVF2VGSOpuiWxn8k9PJz1S19VSHc2Mby4KiW0s1FjWJbYONokNivpEt3+tOR+
	Mb1VACmJvZgM40bM9mnYvSozj1WFIK4HZYenlefWD4uVXGFKjRAlIiTIBksPn6sK1J7+Iy+lSzg
	CzchJBrG8HfyLhGJfCO3CBNjhv/pfZUUY8CNlLD0y5KnHabceyDBrLeQ1nZR569jF09wSoZwZxZ
	DLRDB8VS+IRtmRPcHBq1TLrJuTOpeeC+3Al38H1U1bGxE9tadbrXUfI7g59fK/WQ6JdR/ogP2Pb
	4c=
X-Received: by 2002:a05:600c:620b:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bdcf8bfb23mr188946825e9.13.1798160336573;
        Thu, 24 Dec 2026 16:58:56 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:56 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Anatolij Gustschin <agust@denx.de>,
	David Howells <dhowells@redhat.com>,
	Scott Wood <oss@buserror.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Breno Leitao <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	linux-crypto@vger.kernel.org
Subject: [PATCH v2 0/4] powerpc/85xx: Fix building and running e500 kernels with Clang
Date: Fri, 25 Dec 2026 01:58:50 +0100
Message-ID: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Building a kernel for e500v1 or e500v2 with Clang fails because Clang
does not recognize -mcpu=8540 and its integrated assembler does not
accept cmpi, cmpli and cmp with three arguments. The first two patches
fix these build failures.

The third patch fixes an early boot crash caused by an lwsync
instruction, which these cores do not have. QEMU executes it anyway, so
the crash only shows up on real hardware. The last patch fixes loading
modules linked with LLD, which marks the .plt section as both writable
and executable.

I tested all four patches on a Turris 1.1 (P2020) running OpenWrt with
Linux 6.18.68, built with Clang 23.1.8 and LLD. The kernel boots, loads
modules, and both networking and the SD card work.

I also tested the series on top of powerpc/next, using
mpc85xx_smp_defconfig with debug info disabled and a few test modules
enabled. Kernels built with Clang and GNU ld, and with GCC 16.2 and GNU
ld, both boot and load modules in QEMU (mpc8544ds, e500v2).

LLD still fails to link vmlinux with this configuration.
CONFIG_CRASH_DUMP selects CONFIG_RELOCATABLE, and LLD rejects the
dynamic text relocations needed by a relocatable 32-bit PowerPC
kernel [1]:

  ld.lld: error: relocation R_PPC_ADDR16_LO cannot be used against local symbol

With both options disabled, the kernel built with Clang and LLD also
boots and loads modules in QEMU.

[1] https://github.com/llvm/llvm-project/issues/255879

Changes in v2, both found by Sashiko:
- Patch 1: Update the help text of CRYPTO_AES_PPC_SPE too.
- Patch 3: Test CONFIG_PPC64 in asm/synch.h, because the 32-bit vDSO of
  64-bit kernels got sync instead of lwsync. Nothing changes for 32-bit
  kernels, so the test on the Turris 1.1 was not repeated.

v1: https://lore.kernel.org/linuxppc-dev/20261224205552.40369-1-pepe.schlehofer@gmail.com/

Josef Schlehofer (4):
  powerpc/85xx: Use -mcpu=8548 to build for e500 cores
  powerpc: Use cmpwi, cmplwi and cmpw instead of 3-argument forms
  powerpc/barrier: Include asm/synch.h for LWSYNC
  powerpc/module_32: Set the type and the flags of the .plt sections

 arch/powerpc/crypto/Kconfig                  |  2 +-
 arch/powerpc/include/asm/barrier.h           |  1 +
 arch/powerpc/include/asm/synch.h             |  2 +-
 arch/powerpc/kernel/head_85xx.S              |  2 +-
 arch/powerpc/kernel/head_8xx.S               |  2 +-
 arch/powerpc/kernel/module_32.c              | 20 +++++++++++++++-----
 arch/powerpc/kvm/booke_interrupts.S          |  4 ++--
 arch/powerpc/platforms/52xx/lite5200_sleep.S |  2 +-
 arch/powerpc/platforms/52xx/mpc52xx_sleep.S  |  2 +-
 arch/powerpc/platforms/Kconfig.cputype       |  4 ++--
 10 files changed, 26 insertions(+), 15 deletions(-)


base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.54.0 (Apple Git-157)


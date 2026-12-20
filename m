Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798572;
	b=lUd0GXtFxC82MJVifmqeVXbyO+0O7tCS4LIbfbahdk2OvjyzeH9E7ZFyEt/pHyc4fnLy
	 jSto3qp649o/YYLrSBsH40ySKn9AfFFSBnu+Ziwaa4mZ3XjdS+sbMWJjcXlYM+rcXT7ej
	 ZVyZvlaIyW3B9/vLHb+ATRTNwePOK7fkjsvwQsbP+cCNUag94Iq6wp6DhPVuWJFoDctPe
	 jjx40kOr4HqyIaNfEiLctO21duDi39++kcKqmX4QePPW6Zo6RoK5CEOoqLVjhf/Y86aau
	 oq1o9Pnk9yZs3b9dDrvk67QTZyRUZFuDUIQ2sr56lUbBQRbsSumWLrxGLzMGB+V8B6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798572;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=aH2eqto4mAO11MXf0/Zcv7ynHcOK9IbE/lX7m8MoWXQ=;
	b=tXpp94JBj3yczaHfSbuqeCR09NguVubDCJZcXz+B57uM4HGnEDYRsZdpZJLNLDRLVcGN
	 98zBUlX8UGARUZrtP0nP/h6qXFHcliuXdV2K6pz8RnWT7DklnstVGPokVbh/n6SymLyo7
	 3GVjbK2fRzQvHmHR6T8Hw1k7VJIxZ/cffkS43AI4Ib/d9Eq+9FxL4No0JYDeWfTgEH1VX
	 2DUPlWfcch8a6VHQHdcCeTQbQnMUz64wdZ851xd1KxR6hq0N5yEKmqTtumUNNVemCVK7A
	 1EzvXq1lAF8rH5TPs8xGKEJebc0p8CIq4eReNwMHFcXKWCborcKJSAs2aZ709lGKezg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1rrfEXZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA31B606A31A;
	Sun, 20 Dec 2026 20:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1rrfEXZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75D001F000D9;
	Sun, 20 Dec 2026 20:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797798572;
	bh=aH2eqto4mAO11MXf0/Zcv7ynHcOK9IbE/lX7m8MoWXQ=;
	h=Date:From:To:Cc:Subject;
	b=g1rrfEXZ6vG8aOetn8R37JCdyN4fK8DAK71EwyKOLAOm5Dvdwi6pnB1/sp8kpRRpR
	 KCAqSFZe+zJq/B0qtV8DBvYkwQXTjZ8Bgf6lDbUBSZOmujcetRdUZIkGo7CJ8LvCLF
	 g1N0qCFC9POSvhuC7K+7a1/Pl9MGspOjyglPP4vjRvpPm92zlzSjI87emUDk+Mz5dv
	 CTgMoqhYsC6qSj2vry1bFPgWSx8iEiQzaHeiv/nuRQtL7DK405gelHt+5u3lFYgykM
	 Bku4HxmIvyS+5gWCAFhQc7ZPv7a5dYgBQGczIPRvvKTZdZeIDuzQkblvcS5AeuRhYD
	 Y8t1zgk2EhApg==
Date: Sun, 20 Dec 2026 12:29:28 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Antonio Quartulli <antonio@mandelbit.com>,
	HexCodeYT <pawan@hexcode.au>
Subject: [GIT PULL] Crypto library tests for 7.5
Message-ID: <20261220202928.GB9722@quark>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Note: this depends on the "Crypto library updates for 7.5" pull request.

The following changes since commit 76874cb1de559024a61efbed58986aaadaf1dc09:

  lib/crypto: arc4: Use a u8 array instead of u32 array (2026-12-07 21:38:14 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git tags/libcrypto-tests-for-linus

for you to fetch changes up to 048d80634195597b6cb42f79a20bfe2c02853252:

  lib/crypto: tests: Test some longer lengths in skcipher tests (2026-12-07 21:38:15 -0800)

----------------------------------------------------------------

Add KUnit test suites for ChaCha, AES-ECB, AES-CBC, AES-CBC-CTS,
AES-CTR, AES-XCTR, AES-XTS, and ARC4.

----------------------------------------------------------------
Antonio Quartulli (2):
      lib/crypto: tests: Add KUnit tests and benchmark for ChaCha
      lib/crypto: tests: Make the AEAD dst clearing check effective

Eric Biggers (11):
      lib/crypto: tests: Add some additional lengths to the ChaCha benchmark
      lib/crypto: tests: Add skcipher-test-template.h and gen-skcipher-testvecs.py
      lib/crypto: tests: Add KUnit test suite for AES-ECB
      lib/crypto: tests: Add KUnit test suite for AES-CBC
      lib/crypto: tests: Add KUnit test suite for AES-CBC-CTS
      lib/crypto: tests: Add KUnit test suite for AES-CTR
      lib/crypto: tests: Add KUnit test suite for AES-XCTR
      lib/crypto: tests: Add KUnit test suite for AES-XTS
      lib/crypto: tests: Add KUnit test suite for ARC4
      lib/crypto: tests: Test some longer lengths in AEAD tests
      lib/crypto: tests: Test some longer lengths in skcipher tests

HexCodeYT (1):
      lib/crypto: tests: Annotate POLYVAL test vectors with __nonstring

 lib/crypto/.kunitconfig                   |    6 +
 lib/crypto/tests/Kconfig                  |   53 ++
 lib/crypto/tests/Makefile                 |    6 +
 lib/crypto/tests/aead-test-template.h     |  101 +--
 lib/crypto/tests/aes_cbc_cts_kunit.c      |  239 ++++++
 lib/crypto/tests/aes_cbc_kunit.c          |  137 ++++
 lib/crypto/tests/aes_ccm_kunit.c          |    6 +-
 lib/crypto/tests/aes_ctr_kunit.c          |  196 +++++
 lib/crypto/tests/aes_ecb_kunit.c          |  227 ++++++
 lib/crypto/tests/aes_gcm_kunit.c          |    6 +-
 lib/crypto/tests/aes_xctr_kunit.c         |  149 ++++
 lib/crypto/tests/aes_xts_kunit.c          |  365 +++++++++
 lib/crypto/tests/arc4_kunit.c             |  271 +++++++
 lib/crypto/tests/chacha_kunit.c           |  270 +++++++
 lib/crypto/tests/polyval_kunit.c          |    6 +-
 lib/crypto/tests/skcipher-test-template.h | 1247 +++++++++++++++++++++++++++++
 lib/crypto/tests/sp800-38a-data.h         |   36 +
 lib/crypto/tests/test-utils.h             |   25 +
 scripts/crypto/gen-aead-testvecs.py       |   20 +-
 scripts/crypto/gen-skcipher-testvecs.py   |  183 +++++
 20 files changed, 3481 insertions(+), 68 deletions(-)
 create mode 100644 lib/crypto/tests/aes_cbc_cts_kunit.c
 create mode 100644 lib/crypto/tests/aes_cbc_kunit.c
 create mode 100644 lib/crypto/tests/aes_ctr_kunit.c
 create mode 100644 lib/crypto/tests/aes_ecb_kunit.c
 create mode 100644 lib/crypto/tests/aes_xctr_kunit.c
 create mode 100644 lib/crypto/tests/aes_xts_kunit.c
 create mode 100644 lib/crypto/tests/arc4_kunit.c
 create mode 100644 lib/crypto/tests/chacha_kunit.c
 create mode 100644 lib/crypto/tests/skcipher-test-template.h
 create mode 100644 lib/crypto/tests/sp800-38a-data.h
 create mode 100755 scripts/crypto/gen-skcipher-testvecs.py

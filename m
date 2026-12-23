Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067071;
	b=V1pP/FS4JbTUxATW2zL7470uc2ALd7E1viF7v+9Rh9Ecr+8KuTTnSxZSXbMPSJv7X2vL
	 8OZLmJVbKFmhLvklaJQf8xryrJ6y82XQ+O6jpT5rya+43XR6yJmVuw/JUdjSZ3QHvCl2X
	 cyuvBi7gbKSig4F92xnuyvX3RomzTMc5n5JABiYKNIpJaSzu6mPhsRCLHkGCVlhpDH1HL
	 uizErjmj9YqxZixOfMEtmur2jVrwxAFMfRO8NbKg9+V685BqlCoSOJwR+YTqBgZYW/vn1
	 dGwRK46QMffTrBPylIOhQZRwhA92sYDLwog/7EZFgXheC+SRJUu7/HFAceK6XhbRbzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067071;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AAQzrs1Ctj6L1d87y3MUv6eflwLGgOfriHxcWjgTTh0=;
	b=eSy/b7QHPlDQu7ADEEAJw9oV2TxCqCKCy1amJ5HrRb5QcG9SWJiJObC7ZqwxYQF+JmX2
	 otT7d6br8gvmsP16rY7ufBmiYrAoPgCuKk20ZzgKtcUu5EgMc46+YpIUi3sV2CZPVZaX2
	 VutIEqLTNKlsJU//f4WDzz9q45uvGtSRQ2jmQ0qqRifrYaxRQV7/o48UuaV1NwONdWA+T
	 3NpWVfsnee/e1GESTk4U7ZatcVBgARk3Dt1PvHL2XHY0mlfExePeWcZVAyOeRC0nRaywY
	 L42+ghQb/m4onK095I8dfwBzwxi0GIKplMxTUVlOU5rb0XBa2EZrnDsnF6K5yPqOGbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUEAMGuY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7172F606A31A
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 23:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUEAMGuY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAFD11F000D9;
	Wed, 23 Dec 2026 23:04:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067071;
	bh=AAQzrs1Ctj6L1d87y3MUv6eflwLGgOfriHxcWjgTTh0=;
	h=From:To:Cc:Subject:Date;
	b=fUEAMGuYvb0YdDrb9K5+cbw4tEWv5lFhf0ac4xPol3aNY/EsJl7f6DBiWGe5klfiV
	 3y0hKe20E8eS81v5djA7h7ORsJfWGUORL/vM0NAMPtL5U98+NG37sgFQyBRVwn9zc+
	 rQqzrp8ZTeyyEP+q8buvuBzSnGlLEs7YKPuFdQtlIqrwEtSOVs7DyMbYtBqEkAqd7D
	 5LqkwGUBduukQI1DsMnWM2XWrEEJwid0mFRya9brwxoYvseIkFpWr4nu30PhiMawJ9
	 Oqb58cW7cXV+hH9j9hBvx+4lVpl+c8UuXHkbLllDcHz8AlQ6bdnaAmF1DyK+9MT1jt
	 0IvJpxp11guXA==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: Ruofan Zhu <zhuzhuzhuzai@gmail.com>,
	Forest Huang <foresthhys@163.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 0/6] crypto: Remove unused lskcipher support
Date: Wed, 23 Dec 2026 15:02:12 -0800
Message-ID: <20261223230218.34649-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0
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

The lskcipher ("linear symmetric key cipher") algorithm type and API
have existed for three years but never really got going.  The only
implementations of it have been arc4 (now removed) and the ecb and cbc
templates.  testmgr.c has never tested lskcipher directly, and it's had
quite a few bugs.  The lskcipher API is also unused; BPF crypto used it
for a while but now just uses lib/crypto/ instead.

It isn't worth keeping the ~1300 lines of unused lskcipher code around,
especially given the redundancy with lib/crypto/ which also solves the
incremental support and virtual address support problems.  Patches have
also started being regularly sent to try to fix the skcipher/lskcipher
continuation support without realizing that no algorithms actually
implement it anyway, so clearly the status quo is quite confusing.

Therefore, this series removes the lskcipher algorithm type and API.

The only user-visible changes are very minor ones that shouldn't matter
and just return things to the way they used to be, e.g. /proc/crypto
will once again not have 'statesize    : 0' lines for skcipher.

Eric Biggers (6):
  crypto: cbc - Convert from lskcipher back to skcipher
  crypto: ecb - Convert from lskcipher back to skcipher
  crypto: skcipher - Remove lskcipher
  crypto: skcipher - Remove dependency on CRYPTO_ECB
  crypto: skcipher - Remove struct skcipher_alg_common
  crypto: skcipher - Remove unused statesize, export, and import support

 crypto/Kconfig                     |   8 +-
 crypto/Makefile                    |   6 +-
 crypto/aes.c                       |   2 +-
 crypto/algif_skcipher.c            |  52 ---
 crypto/authenc.c                   |   4 +-
 crypto/authencesn.c                |   4 +-
 crypto/cbc.c                       | 182 +++++----
 crypto/ccm.c                       |   4 +-
 crypto/chacha20poly1305.c          |   4 +-
 crypto/cryptd.c                    |   6 +-
 crypto/ctr.c                       |   4 +-
 crypto/cts.c                       |   4 +-
 crypto/ecb.c                       | 192 ++--------
 crypto/essiv.c                     |  12 +-
 crypto/gcm.c                       |   4 +-
 crypto/hctr2.c                     |   4 +-
 crypto/krb5enc.c                   |   4 +-
 crypto/lrw.c                       |   4 +-
 crypto/lskcipher.c                 | 589 -----------------------------
 crypto/skcipher.c                  | 144 +------
 crypto/skcipher.h                  |  18 -
 crypto/testmgr.c                   |  19 -
 crypto/xts.c                       |   4 +-
 include/crypto/if_alg.h            |   2 -
 include/crypto/internal/skcipher.h |  95 +----
 include/crypto/skcipher.h          | 385 +------------------
 include/linux/crypto.h             |   3 +-
 net/quic/Kconfig                   |   1 +
 28 files changed, 205 insertions(+), 1555 deletions(-)
 delete mode 100644 crypto/lskcipher.c
 delete mode 100644 crypto/skcipher.h


base-commit: 86d355d34e65da9a2d131bbebaa247b6b049823a
-- 
2.98.0


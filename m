Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855416;
	b=jeESqNg6eKvgQLIWFk51KF54LOrzlovVfP6cLU2KRyBvrADTdqcgTgISeDASKODwbuCp
	 CR7ZbAzWT67jNHnAZEsib/Ejht6O19OOtm0KGF9YJc6BPOVsUzuMQAN28Okj4Oh6nsZ5Y
	 QEXdqflaFT3Qbh8tL9OSU3xW4ApUpt/kt4hpmuW7Dgb+e4be82q3oVCqv/554CbrIB0S4
	 gVIpuZQh7Qv9AurWxle62dsxYgmMg1zqJhgeWEpZau+9P0KoygMTJ++l/LuYh3vk3uoFR
	 nYgeCaDnTdBPVg/DVu8kFCH1mtSE0K1XeJnT3MtThbfsCx2IrlZ8RrrQ+Ze0vSAOUOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855416;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=tHSj3gTNrIRde9SnhICSDHBSrAiRQTTD98NT7rbCQ1I=;
	b=Tx4MZcjC8SOrEe9XI5BeCT5xMNWU8Z+kAXH6U8mgY7fJbTz67KxnuIX7FkmX4QlESqSA
	 RTTZumzFO/SujPZY2k98S8wYEB9/f6CfEFNGCWV19+1W9/D4oL5bxSxhLprUFOJQreuLF
	 ZXxqcGFo21XrdjXoaeSf33UXNJeaPSxZ1UDAV+HuqBhGE7CezPticty+HnplhOcfKDUP8
	 AwWLjjBymrNEtK86B/tWsEkxllOi0WaRIUuoIeKicx6eCCLSLQCyiXe/FPKrRh7qsnScy
	 OHpdIz3DxyU6GwHN/MgCBHeXU4GrSfkp8OCRI3q5QpKjaz3scq7zXFD2EuqNQyK8E4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dh6Sd7EK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A859606A325;
	Wed,  9 Dec 2026 22:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dh6Sd7EK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AC811F00936;
	Wed,  9 Dec 2026 22:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855416;
	bh=tHSj3gTNrIRde9SnhICSDHBSrAiRQTTD98NT7rbCQ1I=;
	h=Date:From:To:Cc:Subject;
	b=dh6Sd7EKDuR8tEff27gnisAHUrYz8E84eRqAMEbljcssbIDOG0DkCPcIEu0e69Hs7
	 tRideQeLWpl3kyRo7pQi1IRzOVTp8K10xSG7x70Oo/k0TifwRCWRxT2uER9I6GxcXe
	 I5v3sPYIj508SRzw9ZXYcG9CoorSpZh3p1zoi3UcvGp9poT5TC/xrUx7k2sXzl9vSU
	 uGzssCmtOnl8lQFAykuDOATnQf3Unm26hfPiuakQNh8Arj4ddpQrfhoiytWwEP6prs
	 Fw2KVDZMw8kR+Kn5YooRT4g+corEAjJO2XfnM0TUacEBbjQsFuFdtP9hkUicVm/Ppb
	 PhCZqo67EQHCw==
Date: Wed, 9 Dec 2026 14:30:13 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Subject: [GIT PULL] Crypto library fixes for v7.4-rc7
Message-ID: <20261209223013.GA2029@quark>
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

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/ebiggers/linux.git tags/libcrypto-fixes-for-linus

for you to fetch changes up to bfe0952fd05673193cf5fafab8c2e2c5899b9d69:

  lib/crypto: gf128hash: Link libgf128hash before libaes (2026-12-07 21:38:10 -0800)

----------------------------------------------------------------

Two fixes for recent bugs:

- Add a missing dcache flush to the crypto_skcipher wrappers around
  the AES-XTS and AES-CBC-CTS library functions.

- Make the AES-GCM FIPS self-test use the arch-optimized GHASH code
  when it's built-in.

----------------------------------------------------------------
Eric Biggers (2):
      crypto: aes - Flush dcache in CBC-CTS and XTS linear fast paths
      lib/crypto: gf128hash: Link libgf128hash before libaes

 crypto/aes.c        | 17 ++++++++++++++++
 lib/crypto/Makefile | 58 +++++++++++++++++++++++++++--------------------------
 2 files changed, 47 insertions(+), 28 deletions(-)

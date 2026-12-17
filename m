Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499523;
	b=UwAVQZulFGN9YfbggvtCqDh/rR9vEDv37muVFEVYSDBwtQ7PmY6p9r6OGfod3m+LsGiL
	 44uvxKwLEGs0n16+VwTtyz2fMJF9cj9ryTTnBMq2D9yYfewYIItJC4R65N6R08Q4+wayt
	 Qz0Cpp0qlyjkJJ+kkgwq3W1nDcFGJ/ibgBf8tu5ogzPvcrVmPPlBTJ3DWixJ/G5sqZrsu
	 bsuH59/1EZz77s8xQ0A1veqaox2NBeMJZhp/Y7+jV6kq28H3PLgJL6WQTJ6HRaEHv3zrV
	 EMq+joy2v/NHcGwrGZfs7fUGq9lQLdkgyrfbAW+vyC+KwJWXBoWQPXvPVzBVT3XMjiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499523;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zeq4x112eXAzUVwAiBP8y0E5B578Vg+bW0ZxqGWfZ20=;
	b=Q5j8z+TBV5Nfm/kmNVnko5EIg/lPFjS/AEMlRsrA2Y7yP82/vmIlMBvnR1pvLKfXj+rz
	 EiEzw468FcTPtdf05ICOXlGmYG2eqPCryCpnunmPY3YW4Bki2q74En3XkTnHGsT21iSAg
	 1KUdZwb2ZtuicP6BOfv9rCtRxE/RQQSPrBWJv7U8ZmaVY/6+dmOgfdXcEekAvhZ0ZrJp0
	 Pr1WsLSOHEIDpBMB+qgLLQgg2AnTQL2C+Pfffzsh/cnLE/HxFac5slJhqbvqSlUO8A8Iz
	 Va5/9KMyTx9rb7HElSFsddS38otHOwwkWqkXW2ArozEyC/GbgXF3gL1aLiHf3og72mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Spvx60Rt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C77606A31D
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 09:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Spvx60Rt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 090511F00936;
	Thu, 17 Dec 2026 09:25:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499523;
	bh=Zeq4x112eXAzUVwAiBP8y0E5B578Vg+bW0ZxqGWfZ20=;
	h=From:To:Cc:Subject:Date;
	b=Spvx60Rtmx8/3AB8cPSypC9af7jy+XYI0LjjGoyyhc2haiendzcRCGR//NhV4YkCj
	 so7sH7BW1304KB/7SfBlsV8TebKrCxjiCvFFuQBKsejSbsCJisFzPGlEAmThhLpY7u
	 RxTn4iqUlzeWYXiC3V9ss/NxoPKBaW4tvEUWABr0JIYJhqre/tDKsDZIdXzoJO7SlI
	 csZrFGpYwTXQ07awf9zfR6bve+TvfBRTh9a053fdflcbnATTAP7bLo3e4Q7orimmyB
	 bSsjcGGAdmoflXIPHYBtsq6RXgHQklfkgQZmFc5rYejXkjV1EsYxqvV01KxquhYyLN
	 qjMWICYbRkLZg==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 0/3] lib/crypto: x86/aes-gcm: Clean up comments and names
Date: Thu, 17 Dec 2026 01:24:50 -0800
Message-ID: <20261217092453.208122-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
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

The AES-GCM assembly files were written at slightly different times and
a while before their integration into lib/crypto/ and the addition of a
new gf128hash file paired with each one.  As a result there are some
minor inconsistencies in the code, naming, and comments between
aes-gcm-*.S and gf128hash-*.S, and also within aes-gcm-*.S themselves.
The commits that moved them into lib/crypto/ handled a couple of these
already, but most were left as-is to reduce the diff.

Therefore, this series cleans up comments and names in aes-gcm-*.S.
There are no changes to the generated object code.

Note: there are various cases where things are done a bit more optimally
in one place than another (usually with the newer code having the more
optimal version).  Later commits are planned to address those.

Eric Biggers (3):
  lib/crypto: x86/aes-gcm: Clean up comments and names in AES-NI code
  lib/crypto: x86/aes-gcm: Clean up comments and names in VAES+AVX2 code
  lib/crypto: x86/aes-gcm: Clean up comments and names in VAES+AVX512
    code

 lib/crypto/x86/aes-gcm-aesni-x86_64.S | 245 ++++++++++--------
 lib/crypto/x86/aes-gcm-vaes-avx2.S    | 219 +++++++++-------
 lib/crypto/x86/aes-gcm-vaes-avx512.S  | 352 ++++++++++----------------
 lib/crypto/x86/aes.h                  |  27 +-
 4 files changed, 403 insertions(+), 440 deletions(-)


base-commit: 124e3c7c4e4cc24c88eaa139f75024000c4cc910
-- 
2.56.1


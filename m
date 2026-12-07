Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796666781;
	b=3eQLYaDxy5nfqmcfxOeDtiViFKz5Fc9j3Kgkawe0ln1XQnHb2Fp9ay4a7uyjwR4ag8bm
	 +r4yxF53V1M0+CW9X4Q/C38ONIZp8uwbfJXAedSM8D4mgWolmNhhhb+2EE33S3CANptqp
	 bAXhtXTi5dTe3KE0+NBfLCW1S4Edt3b/MBeqwYi0i+YwqNoJXi/ZLZB83u+Y5rEwocrsh
	 posEQmUFIGkKozG95mrwDgBJCvFPcKc0bjWzUeKbognSW9CGj54o/uZ7bhdhK0YJ+Df3F
	 Jam08087gnKuQGprKCNWBTG2dqBRR5AEgmLdWHxLUjLZkwKcQ2WlEO+pCPTpzBk09/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666781;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=lD7aISk5jr5bMETm0BGPByMCmuVEV9bOE8cw6a8E+hk=;
	b=2qS/ub+KcAqwEQhR4+or4swv7BSBmDc9Si4R4xpBi/1xc93/8SR8rSTQPOzxc2492tKl
	 ILCO8rdgpuCJPgnviNNJPROcfNrhhYwQrlO6lp32YvOJ83FeQh62hWXjbH8FhORhjDeNP
	 VwkfCw2CSYK4aptqimwKJp10zIklLKhAJSkgVCbSH+M6zrp0F4tLJMpcs5Ri2AneRj0Fb
	 awuaQscnH/7TqffgBBi+9oRy7lytFubjiqzCsVi6nMqSCsXQrFXfrwstqwzKrzXoOh+HW
	 rVs7Gvly/RvICJiIy+8L+Zezb1AdaPTOMtO6hxnPUsZ1jkF7SiR6gWZxQ8rWhggn34w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=gIVkGlvy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615D1606A32D;
	Mon,  7 Dec 2026 18:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 615D1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=gIVkGlvy
ARC-Seal: i=1; a=rsa-sha256; t=1796666771; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=dAGO080yLhHvv+GPS3Irm7E2TwPvlTxAamoNM4n5PucnY1HBqBHa7ncw5wtsssJZsdIyQSdnowSOA3i9hTf/x3eFQr5UxOAYDh46xJET2cQrIfyZDVmV/Ey5IvUZ4Y0squwNyrF9myNRUnR545JPiq4SQ4OCv1fLc7RkHVGNUAY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796666771; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=lD7aISk5jr5bMETm0BGPByMCmuVEV9bOE8cw6a8E+hk=; 
	b=HZlG+Trzoe2MH1efUAiBWct3vj6xQclKa7xVoCgm0PvHsz4byHsX3XwnSXCR/J2pST9exJoQZMLWLQDWAqfnCiCgFdfHn2spduA1ls7oV4HEmoOiVuWkPbE7Orgd33gf2r86MRijL8+ShzEj9AXukki+BOldqrH46ntsnZKq0Iw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=gIVkGlvygZatAYixUnWJaC/v92XexEtmI6j8I9stpsGldzbdUdffhWsAGLu0Hap69fLixF1MqcrJbd3v/A4DDUH5ABQgPw6F4xeIFoVDoLQOXcwHyGehlWUA5XjR1Qr2wec97/Yn62gC3u8zSoLUfZZ79D17O8Mi8Ly4Mv63uLQ=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=lD7aISk5jr5bMETm0BGPByMCmuVEV9bOE8cw6a8E+hk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796666769854957.5739702607244;
	Mon, 7 Dec 2026 10:06:09 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] lib/crypto: Add an Adiantum library
Date: Mon,  7 Dec 2026 10:05:59 -0800
Message-ID: <20261207180601.58663-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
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
X-ZohoMailClient: External

Adiantum can only be used through the crypto API at the moment. In this
series I add a library interface for it similar to the one for AES-XTS.
I also converted crypto/adiantum.c to use it.

I used an LLM to help me with the research, the initial code, tests and
reviews. I did the final changes and reviews myself.

Laveesh Bansal (2):
  lib/crypto: Add an Adiantum library
  lib/crypto: tests: Add KUnit test suite for Adiantum

 .../crypto/libcrypto-unauth-encryption.rst    |   7 +
 crypto/Kconfig                                |   6 +-
 crypto/adiantum.c                             | 512 ++++--------------
 include/crypto/adiantum.h                     | 107 ++++
 include/crypto/internal/adiantum.h            |  69 +++
 lib/crypto/.kunitconfig                       |   1 +
 lib/crypto/Kconfig                            |  10 +
 lib/crypto/Makefile                           |   3 +
 lib/crypto/adiantum.c                         | 369 +++++++++++++
 lib/crypto/tests/Kconfig                      |   9 +
 lib/crypto/tests/Makefile                     |   1 +
 lib/crypto/tests/adiantum-testvecs.h          | 225 ++++++++
 lib/crypto/tests/adiantum_kunit.c             | 166 ++++++
 scripts/crypto/gen-adiantum-testvecs.py       |  66 +++
 14 files changed, 1126 insertions(+), 425 deletions(-)
 create mode 100644 include/crypto/adiantum.h
 create mode 100644 include/crypto/internal/adiantum.h
 create mode 100644 lib/crypto/adiantum.c
 create mode 100644 lib/crypto/tests/adiantum-testvecs.h
 create mode 100644 lib/crypto/tests/adiantum_kunit.c
 create mode 100755 scripts/crypto/gen-adiantum-testvecs.py


base-commit: 4a0b86f8d3026460046cf6a2177527c85737809d
prerequisite-patch-id: c8aef1697a5fb33adb332f5a8fb27e6ee538969d
prerequisite-patch-id: c195abe5e80770ec069a5ec9316dab45d00d0da9
-- 
2.43.0


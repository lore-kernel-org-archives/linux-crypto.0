Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042248;
	b=GjRkKPuZsEI0Lg18HaNwiv0atAw34A+Pal8gIFtYHsC+3953SdAzUBUcTwy4+nLIZK0f
	 /8OaSHP87RlUzJ3HGLza90Tj89yHdbqBZQaOLitv1K26j7S7hMlG4D+I9Diqi8/ikdOqU
	 iQn8qHqztmCgysaTplWErYk5PMEodGX0zAKHNNtWEEZRfry/ME4KTHnejGozVSPUCYSl4
	 Dgbr+rudHGfQkXeDWUfI0BaPYIdmQUJWJgP55xi9eft1N/2lTgt6te4QRZEHowO6g2/5o
	 4asybxIklkWsJ/dyp71lIdcdrZqwBJhe8vvi0/fi5DtHbtfqvmGlXyzt6mTsF/++EXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042248;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=O+f8oto26MxMhaeQZENeLzl2rhNI3tDAcXcymZT8PBY=;
	b=rQTrpjc1+AAQ3XbXr2JT4l+mArIZPqn69QqiPTdDc0JLziwz6RKAOGU6HMBrm7uQvCbi
	 omnAxExq9LuR5Zvl8atXCOL/F7QoStfonPsUNMbr8k3lFhOAVYO4TUY5ucAI5/gSTtX8W
	 eT8CJnGiayqKrtZ49r0qLbzyIJmHNkcTo9U8EJ4/LMr2yowxoO4naMG/q7LuecaWVPv0l
	 klqGaKQzftx4LpWKqx1KyOPIaQ9Di72N0Z1rEquu8eU31W2drZ7z2jpA1v9zo4VWCq161
	 T2s+mqm3CrQG1ei71ldP/N/vIOxdQ6Exn890DOeyXL4fCLuwjAG4Y9P6gBhBrMMMvMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=G+Sqzh2A;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34290606A31C;
	Mon, 30 Nov 2026 12:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34290606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=G+Sqzh2A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=O+
	f8oto26MxMhaeQZENeLzl2rhNI3tDAcXcymZT8PBY=; b=G+Sqzh2A6u2hlbXLiJ
	KVs2ERgbUSeFRqVyXjgYA/v/dNYmnjmdtQQ8sI4wxmeBcoC96rZQ6VuqXjQxCoZx
	0dZQ24sECKMZ04+mM4Qmnjc7O8YCwgPWZ7wSlB+5fbB95SbuRjQGSF1YOdKr3leO
	a9vgSZqYJGFGmlrOErLYLfSfk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3Hz29bQ1rsEJkMA--.48199S2;
	Mon, 30 Nov 2026 20:36:13 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: herbert@gondor.apana.org.au
Cc: davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	ebiggers@kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] crypto: aegis128 - select the skcipher API
Date: Mon, 30 Nov 2026 20:36:11 +0800
Message-ID: <20261130123611.72886-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wD3Hz29bQ1rsEJkMA--.48199S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KrWfKw4DGw4kAFW7CFyxGrg_yoW8JF43pr
	s3Kw4kGrZ7AF40y393JFWxGFyfX3s3Ca15CF4rJw4I9as8ZrW8Z39avFW7CFyDAanrAF4U
	X340kF1avw4UGFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRJGYQUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7R6ocWsNbb5PngAA3O

The generic AEGIS-128 implementation uses
skcipher_walk_aead_encrypt(), skcipher_walk_aead_decrypt() and
skcipher_walk_done(), but CRYPTO_AEGIS128 does not select their
provider.

The AEAD dependency previously selected CRYPTO_NULL2, which in turn
selected CRYPTO_SKCIPHER2. Splitting geniv into its own Kconfig
option removed that indirect dependency. AEGIS-128 can now be
enabled without the skcipher implementation at the linkage level it
needs and fail to link.

Select CRYPTO_SKCIPHER to provide the walk helpers at the required
linkage level.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: ba51738fa789 ("crypto: geniv - Split geniv out of AEAD Kconfig option")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 crypto/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/crypto/Kconfig b/crypto/Kconfig
index 981d5dc..b246e01 100644
--- a/crypto/Kconfig
+++ b/crypto/Kconfig
@@ -747,6 +747,7 @@ config CRYPTO_AEGIS128
 	tristate "AEGIS-128"
 	select CRYPTO_AEAD
 	select CRYPTO_LIB_AES  # for AES S-box tables
+	select CRYPTO_SKCIPHER
 	help
 	  AEGIS-128 AEAD algorithm
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244


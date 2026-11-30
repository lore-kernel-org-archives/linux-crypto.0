Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042003;
	b=EVky71C7H68GdnpeJVfhjGc4vy984FZVPSvRWjPy1McYoaoWgdgX2v1YMZgu81AghJc5
	 MUMuG6Vq7BGQzNWvKatLqPYTMESIufiBKZGPYAsrLkpS6+VlBPMXO4DFUGulFDCWTUwkK
	 buat1C8ph80vhxuqZOjRZaNi4OmlN6BYzRj+9bBZvGKfnymKiY8MGOV3vAue46eDZ6406
	 bxq8lV+m7T5PoPg70Q5YmyksdrKFp1B5gpsPJT+zvyPw32eT74KzSMzd4IXC+lyC0SPjh
	 W1Q14GZT/Su/PR19XdYFWkn+9xs0yM57UNCGJVqwUFr3iBKFV2SeFplu7vAxS0T39dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042003;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=LBCRDkhvQ8XiKZ9I4Jun6PZxL5b4OS4JaQP9sIbsDo4=;
	b=T7kYrDtBTboKJlHvPdvRZndxTYZSBsWJ3D30BsPd/KP38shv4j7P5ZnsKhZ83n3c/WqH
	 RLPlHgT1hHGbkKdYY8KB9yeJoQB1idf136Hbu3ZFPZ0trwzYjheO1I4avtlA8xdFSTduK
	 PbLuxHfNqn2uGl8cGaX/bCYtVx/7ULM/zUGMuHRYH614fKMhl932+Rsz7FPOsjXxNoeos
	 37JuepZu8tOvdke0/ABM8CBsdck8G6utdr4FS1LhTLl0doBN2bRIugmOOFW/z6JLAcLtn
	 TRDY/K7Z8NeCqp0ELYE4Db0lU7pB+uFm9mGp6LUozhPPjwE7nnnXm9Lks6or5pv5aVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BHhMHwxH;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2404606A325;
	Mon, 30 Nov 2026 12:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2404606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BHhMHwxH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=LB
	CRDkhvQ8XiKZ9I4Jun6PZxL5b4OS4JaQP9sIbsDo4=; b=BHhMHwxHz7acwcmaMe
	k54aaOqiXkh1bJnd7ulxQWoyWASEFnXCwJ6jYySqUPQjbqYI7GLjq3lOHgEJZi/3
	0Zm92VhkMH3teyq17bAGtS4JEwggJnWIcHC8DNqLGCeuJCOg+amAMQoU8Q+hz+rQ
	/BsP7lKeZ7KWVLnbyQtki66As=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgC31aStbA1rEOUgJA--.11779S2;
	Mon, 30 Nov 2026 20:31:42 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: herbert@gondor.apana.org.au
Cc: davem@davemloft.net,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ebiggers@kernel.org,
	hppiscas@163.com
Subject: [PATCH] crypto: x86/aegis128 - select the skcipher API
Date: Mon, 30 Nov 2026 20:31:39 +0800
Message-ID: <20261130123139.71764-1-hppiscas@163.com>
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
X-CM-TRANSID:QCgvCgC31aStbA1rEOUgJA--.11779S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gr1DZrWfKryruF4fCF45ZFb_yoWkXwb_Ga
	y0k3yUX3WS93sruF4UuFWfXF1Sv3Z7uFn3GrW0qFZIyFy3WFsxWa9F9w4Iqw17K3yUAryF
	gwsayFsIqw1UKjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUU8nYUUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7g5kLWsNbK7wYgAA3f

The AES-NI AEGIS-128 implementation calls the skcipher_walk_aead_*()
helpers and skcipher_walk_done(). Selecting CRYPTO_AEAD does not
ensure that the skcipher implementation is built at the linkage
level required by the AEGIS driver.

Select CRYPTO_SKCIPHER so built-in AES-NI AEGIS-128 does not
reference a modular skcipher implementation.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 3a7dfdbbe333 ("crypto: x86/aegis - stop using the SIMD helper")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 arch/x86/crypto/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/x86/crypto/Kconfig b/arch/x86/crypto/Kconfig
index 20f5e2a..39384fa 100644
--- a/arch/x86/crypto/Kconfig
+++ b/arch/x86/crypto/Kconfig
@@ -318,6 +318,7 @@ config CRYPTO_AEGIS128_AESNI_SSE2
 	tristate "AEAD ciphers: AEGIS-128 (AES-NI/SSE4.1)"
 	depends on 64BIT
 	select CRYPTO_AEAD
+	select CRYPTO_SKCIPHER
 	help
 	  AEGIS-128 AEAD algorithm
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244


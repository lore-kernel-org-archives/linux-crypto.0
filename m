Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908270;
	b=CFSVYFmryTskLF8E0HWEp6ZO5EkPRS5fSrUeF3iCfCaWg9V7jCui6Gds75lgnzfieHJL
	 PsDHypOS/aO+OKe7Rj2dmmjPVbIWvwGklY/IYJ9ikiYQ7HiV4vhmcuYLyx2/vNZH8zsn0
	 UCVQVjHXvyyC/sDWBl3MPRjrEZ6afhcX2rnUYNfIWLXke9W1bT+nW/kGlUhBIcn03QEVp
	 NEWzvJWwp4vrNwuy3xZ2Ushpcr3JcIHldiueF/ra8UbLmDKbFDygLRxXE/witFBsnOGGY
	 8Lo3X9PwV649eNHcCW48zrnWdV1sEl36fgXbmI3CtRI3ztlgPeh9zOVA0SP08oTNL4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908270;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=Fjr1c6SHZL5nsJ/ulluCpi/QOL92ADcdWsZGPyBKA7Y=;
	b=pIbC7tyvtM1iyOL+bUmTOf+xE5LHUHyzj3D3y2b6eK8eIIkE/ByNXNnKreqb5vA3dNnb
	 J8ahRuyDzhoHp4v6rQiNJWlurfU/hoEwX8fVxZ7Oi5HeGWurlBLQ1qjuDAd8spN75DcIB
	 jNLxC3GgjL93x6/oBrreRTmxvT2YRrV9MRmi3ufqO0/6O4FoiYPuTorMVC/gh9TKifkCR
	 o05CV5kwesUzWnqKCUDcsSwqdf+paqDFGh4ae7LukjimVICeS9U7xNbHoL4UjlE5woZLY
	 eHtuUioOxU/bvyHK0KKFF6WvR2kwWLoRQ9Ac9JGQxH+BR3vfpcZqR83xHCYZVR5mswg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D4A606A333;
	Tue, 22 Dec 2026 02:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54D4A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S15;
	Tue, 22 Dec 2026 10:57:43 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Horia Geanta <horia.geanta@nxp.com>, Pankaj Gupta <pankaj.gupta@nxp.com>, Herbert Xu <herbert@gondor.apana.org.au>
Cc: Sahil Malhotra <sahil.malhotra@nxp.com>, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] crypto: caam/qi - use acquire/release for ctx->drv_ctx[type]
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806013.1290947.11020447000302545424@otcaix.iscas.ac.cn>
In-Reply-To: <179782913186.3824460.109159275563005244@otcaix.iscas.ac.cn>
References: <179782913186.3824460.109159275563005244@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S15
X-Coremail-Antispam: 1UD129KBjvJXoW7Kr1kKw4Dur1kXFW7uF4fGrg_yoW8Cr4xpr
	48Xw45K3yjyaykGFy7tw4xWrySga4ftry5Jr1rWw1aka1UWr1rAay7KrZrAF1xAr18JFyU
	XrWqqw4Fkr1kAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmqb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2
	jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082
	IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv
	7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I
	0En4kS14v26r126r1DMxkIecxEwVAFwVW8JwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE
	7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI
	8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVW8JVW5
	JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJV
	WUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIY
	CTnIWIevJa73UjIFyTuYvjxUg9jbDUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

get_drv_ctx() uses double-checked initialization of ctx->drv_ctx[type]
without memory ordering between initializing drv_ctx->op_type and
publishing the pointer, or on the lockless fast-path load. On weakly
ordered architectures, another CPU can observe a non-NULL drv_ctx
pointer before its fields are visible.

Pair smp_store_release() when publishing ctx->drv_ctx[type] with
smp_load_acquire() on the lockless read.

Found by static analysis and manual code review. Cross-compiled
caamalg_qi.o on arm64 against mainline; not tested on CAAM hardware.

Fixes: b189817cf789 ("crypto: caam/qi - add ablkcipher and authenc algorithms")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Pair smp_store_release()/smp_load_acquire() with Fixes tag.
- Restore Sahil Malhotra in Cc and thread under v1.

diff --git a/drivers/crypto/caam/caamalg_qi.c b/drivers/crypto/caam/caamalg_qi.c
index 2f2682c8b..992b6c4a1 100644
--- a/drivers/crypto/caam/caamalg_qi.c
+++ b/drivers/crypto/caam/caamalg_qi.c
@@ -841,7 +841,8 @@ static struct caam_drv_ctx *get_drv_ctx(struct caam_ctx *ctx,
 	 * known at compile time. Invalid arguments are not expected and
 	 * thus no checks are made.
 	 */
-	struct caam_drv_ctx *drv_ctx = ctx->drv_ctx[type];
+	/* Pair with the release after context initialization below. */
+	struct caam_drv_ctx *drv_ctx = smp_load_acquire(&ctx->drv_ctx[type]);
 	u32 *desc;
 
 	if (unlikely(!drv_ctx)) {
@@ -862,7 +863,8 @@ static struct caam_drv_ctx *get_drv_ctx(struct caam_ctx *ctx,
 			if (!IS_ERR(drv_ctx))
 				drv_ctx->op_type = type;
 
-			ctx->drv_ctx[type] = drv_ctx;
+			/* Publish the initialized context to the lockless reader. */
+			smp_store_release(&ctx->drv_ctx[type], drv_ctx);
 		}
 
 		spin_unlock(&ctx->lock);


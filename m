Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696396;
	b=sL4TlU/myO7TlyZHrMmUfzftgcGsvcKkv0sce9jr8jtKBTWgYmQzyvDJSiHf34zBPIqX
	 NMW7gJ+i8l5OhspwkxUkmGhX5JKFifZuQg9VIwix2hDffdc3nkDgrkJZ1CN/njUXB/Gvh
	 YPiQLmNUzHFDi9qBn5mGm/wHwn2qxtara5qdL5Gkgf2L7j7RHFE5KFxxG31ebWQJePSoU
	 Bx1P9932pTdIGuqUJLfAC7onGBxcuf5v0Btal3u24kaU3PLHq2mS6TydvyxO/q4wJAd3O
	 Q1ptQCJmtWJdsFx2U+z86Tuy+xOB0RSYOvBPyI5VGwmAun1K5h2c7wNY5gacHJGML5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X5PIMt111EjZiB1VslSjAty1vB6tgsxA63Y9xr8w/V0=;
	b=xSDvLsxeW6BUTWOJb6AMFlYfPMLtLwtinsOe9d1imC6qO+Hd7AFb/5BJaYv95XmLAUUw
	 Q/H/4Y16Hcx0WIwvkGwvhOyAb4Wg2otWAATyyV4BeWVES3kPubqbtOnUEGRpSh6amhPXu
	 07p+2H9ChboL1koxRqBAP3V1IPxLaExwlHAcPfWWT7KU6Ey8f8fF5570AG32Y7AbRLZmB
	 fOxd2AwRj7A7Lua6SRVDcpUdmtULU06GK89oszQ4ybp2oz7UsD0UHT56dYsrOwzTK34y8
	 87y9dXgGeZikgpgDctT9pDfOd5k8Wnv8a3oCWUzFZi/S5Y/VpblwQL7KSIjCNjr1ntg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=czJGxutn;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B64606A31F
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 05:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55B64606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=czJGxutn
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab58f2d41so18371021eec.0
        for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 21:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696395; x=1799301195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X5PIMt111EjZiB1VslSjAty1vB6tgsxA63Y9xr8w/V0=;
        b=czJGxutnzs7WJRrsobW8iyatCHXfe0aT3QWjjiIcraywidiYdsqrGBpiccFmTaGitP
         EGrYjRU/N+fp+YzFN/vVnQ0RjHG2MJ11JRr6mnBUcg+PTI9MuS9ba805Vy2P+XbKYwGK
         YiEyXbK22rk9dXzQNi2yc78CGgetCNCEbg1SymqP+ML3UPHCqEgImX4PeaWBL1E7g+7V
         81U4KHCeW9hjYOPkXe0okISuI/+dg0OsjjgE4SC6XZMgvuzDtGPxl8Wj+w0+cCJLKM7+
         LSoib4VboW4MQFswdipXwfJhDkmY2REe7XNLugX5cVfL8xC+hJDYP7tFoYy+Wsid7rxB
         7OBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696395; x=1799301195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X5PIMt111EjZiB1VslSjAty1vB6tgsxA63Y9xr8w/V0=;
        b=yD+Z6oYVMA5EQ5y+drDlgir1TxDccoT1zKUeI1IxyhROytcjRjp47zTv8VTeJA2SPV
         tQLV7dw00nm+qIhRDklFb6wnnwacAfAp0BFSVjXNl+1CSjPL25VyPKYS0QqMTfG5nEOs
         fJBktUhBlBI61Uy5X6oe5yzuV+PKa4vYnFycfofCCMbGtEZhtaPnPjFKmxKnzlbOdPjl
         iskJqThSFbwQXZdOSnb1uIakuqXNAISgmXKS0KyQSt9raBEKg4dj4RKSBwtHOObPlBTR
         WwF+oRwl983GpPKvNtFGavNTmzY7qEUZBY9w7jBxVrad0eI6nz9Kx3Ek5wRkcSZ8Zq6e
         DjOg==
X-Forwarded-Encrypted: i=1; AL+hErED+TVcpVy4Kb1zfjzWu+Td/tJQb1invMaFTMoTXSCwQyR6k53EypAIwDuhaVImndgVd7mTBmIxSODFlQI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2qXeW8bm33LTZDOahp2u7MULUG3XHu5irUBQqeTas3iW5FHz0
	hA0yMNE6IaqHZGJmG7bAXqpsB6ocJUNrSOpjg0tVXhMc3RnT6sRMzz/z
X-Gm-Gg: AZFdTZdt5x+1NRQyHvU633E7kUkBC6l4e3iZMoy1pjEZ8PQ5Oj6uRH4Qck/qJBNqyZm
	1BQw8G6JYkK9xfON+LPBOFKQdxMU06dwwjgZwZl8/S8ka+CNZtUDdczXXikV/bzMpvWapp41gqZ
	u0E7ov81mBwwtgXlWetqNDkGzRZ95rQMzwMV2exx3mCLmda54IxcF5/FwtvWnUIQmtqc2xDQkSU
	O9CsS95e3AjdOcTQolaBxPZWRK5/wEX9V49EZoQnEaK/ncD6baPvEAfs+k693RKt6ZyyDQ2yvli
	1YSSg+BSu21BxGjd6dTLTg8F8V36rdgAhhxgz491pfyf9P43k6kGeuhH2TNlmbrdbjTG2jd9Yt9
	Mf48stHiPK4yncx2nc6qUfX6JihznYmHV+c0Up+M08GWCVoka0YIKeAWd/kDWb9+KgaQZ/LBWmi
	e3qR3/OuacuxsEIFVli+6NRZ5XOetSgpDwlIIcXxIGd+G0Z4KSCB7q+zvoO2pD58+IviXVJGJHA
	1kKFXUqzyFFZuZ2wwbJeH8rKSbxvkrNEWEEJmfIhgXkuFiIsF6itH+EEH2mia51wpJCT+3PPBYl
	0RCHfVYjSHB5F9uxHbO9itt3d2R+HZCT9+TV
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr42387455eec.5.1798696395340;
        Wed, 30 Dec 2026 21:53:15 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm44510234eec.17.2026.12.30.21.53.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:53:15 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Neal Liu <neal_liu@aspeedtech.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-aspeed@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH v2] crypto: aspeed - free IRQ before tasklet_kill() in aspeed_acry_remove()
Date: Thu, 31 Dec 2026 13:53:08 +0800
Message-ID: <20261231055308.2177548-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

aspeed_acry_probe() registers aspeed_acry_irq() via devm_request_irq()
before enabling the clock, initializing done_task, and allocating the
DMA buffer. In aspeed_acry_remove(), crypto_engine_exit() and
tasklet_kill(&acry_dev->done_task) run without freeing acry_dev->irq.

As a result, aspeed_acry_irq() remains active across tasklet_kill(),
dmam_alloc_coherent() teardown, and devm_clk_get_enabled() clock
disable during devres unwinding. An interrupt arriving during removal
or probe error can access unclocked registers and re-schedule
acry_dev->done_task after tasklet_kill(), leading to a use-after-free
after devres releases acry_dev.

Switch to request_irq() and free_irq(), moving request_irq() to right
before aspeed_acry_register() (after the clock, crypto engine, tasklet,
and DMA buffer are initialized) and killing done_task on late probe
failure. In aspeed_acry_remove(), keep crypto_engine_exit() first so
in-flight and queued RSA requests drain while the IRQ and tasklet are
still active, then clear ASPEED_ACRY_INT_MASK and ASPEED_ACRY_TRIGGER
and call free_irq() before tasklet_kill().

This issue was found with an experimental static analysis tool we are
developing and confirmed by manual code review.

Fixes: 2f1cf4e50c95 ("crypto: aspeed - Add ACRY RSA driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Keep crypto_engine_exit() before freeing the IRQ and calling
  tasklet_kill() in aspeed_acry_remove() so in-flight and queued RSA
  requests can complete instead of stalling crypto_engine_stop() for
  10s and leaking engine->kworker.
- Clear ASPEED_ACRY_INT_MASK and ASPEED_ACRY_TRIGGER before freeing
  acry_dev->irq.
- Switch from devm_request_irq()/devm_free_irq() to plain
  request_irq()/free_irq() since aspeed_acry_remove() always frees the
  IRQ explicitly.
- Note how the issue was discovered in the commit message.

v1: https://lore.kernel.org/r/20261230153458.1757591-1-0xbeac@gmail.com

Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_CRYPTO_DEV_ASPEED=y, CONFIG_CRYPTO_DEV_ASPEED_ACRY=y,
  make W=1, 0 warnings). Reproduced pre-fix KASAN use-after-free in
  aspeed_acry_done_task and verified 10/10 clean iterations with v2
  in QEMU with a DT-overlay harness; not tested on physical hardware.

 drivers/crypto/aspeed/aspeed-acry.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/crypto/aspeed/aspeed-acry.c b/drivers/crypto/aspeed/aspeed-acry.c
index 7ef7013..46c1eaa 100644
--- a/drivers/crypto/aspeed/aspeed-acry.c
+++ b/drivers/crypto/aspeed/aspeed-acry.c
@@ -729,11 +729,6 @@ static int aspeed_acry_probe(struct platform_device *pdev)
 	if (acry_dev->irq < 0)
 		return acry_dev->irq;
 
-	rc = devm_request_irq(dev, acry_dev->irq, aspeed_acry_irq, 0,
-			      dev_name(dev), acry_dev);
-	if (rc)
-		return rc;
-
 	acry_dev->clk = devm_clk_get_enabled(dev, NULL);
 	if (IS_ERR(acry_dev->clk)) {
 		dev_err(dev, "Failed to get acry clk\n");
@@ -772,15 +767,22 @@ static int aspeed_acry_probe(struct platform_device *pdev)
 						 GFP_KERNEL);
 	if (!acry_dev->buf_addr) {
 		rc = -ENOMEM;
-		goto err_engine_rsa_start;
+		goto err_tasklet_kill;
 	}
 
+	rc = request_irq(acry_dev->irq, aspeed_acry_irq, 0,
+			 dev_name(dev), acry_dev);
+	if (rc)
+		goto err_tasklet_kill;
+
 	aspeed_acry_register(acry_dev);
 
 	dev_info(dev, "Aspeed ACRY Accelerator successfully registered\n");
 
 	return 0;
 
+err_tasklet_kill:
+	tasklet_kill(&acry_dev->done_task);
 err_engine_rsa_start:
 	crypto_engine_exit(acry_dev->crypt_engine_rsa);
 clk_exit:
@@ -794,6 +796,9 @@ static void aspeed_acry_remove(struct platform_device *pdev)
 
 	aspeed_acry_unregister(acry_dev);
 	crypto_engine_exit(acry_dev->crypt_engine_rsa);
+	ast_acry_write(acry_dev, 0, ASPEED_ACRY_INT_MASK);
+	ast_acry_write(acry_dev, 0, ASPEED_ACRY_TRIGGER);
+	free_irq(acry_dev->irq, acry_dev);
 	tasklet_kill(&acry_dev->done_task);
 }
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0


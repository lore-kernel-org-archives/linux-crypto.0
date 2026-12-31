Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696430;
	b=XORFBFGywkodaentI5IJNHmwk9EIkAARBL2cKET6OKLgMlhSsq3sHmTnf3bE4We6jhyT
	 9BXyl4WitkmCGoW3JGGxXQl8EHtyxCkwr6wMCJmLcVdB56JBPSUzIKsB+zvHe8UEXkK/X
	 paX2Oj7odE24OU8/LPwHZviG0r2jIBYedlMV5Vw6diDk+asnwSp1ylcf0Dw0mCHKm2CnX
	 CIny6rhYRwyXzq4wrx72RItGAzthESzrzevR8YCpQ3/VVKBfjJemun+ghQFjD8vqfyFDX
	 /lndjgberwWZCVpk8Z7UA/2q98M6FPb9UlfICHiOj/6mVYa7iSxNJ+WU64HM+ETJvYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VTx5gxntbKKfsoVfjEDtGrAwr6b+cGwh35byvV/btpk=;
	b=D2rE9jpD/2qa+xDLOWilvtAVosZJTtgEUtNyTgotnK7aBfVmn2LixfeOpBkI14aQYOUD
	 U7EJI0aan1/QURhgMColzydRft55W69rVN3Xegu+CgKT0FjsBQ+fIXnqSA1c9uV7N2Bln
	 JfpUw3EHJxRu5hNatHWKc/qCId1h2ob3U3d49zvbehff82679MthqIoBwKHxDPiRRndp8
	 3r8pKA/ukGliAwspdUgnigND0N8gD0Wbsom46ADBQd244EAcL5kXFY5XBwamZABqWvd8d
	 fhIAz3bAtvUR1bu1BMDwXwkGWut7HijwlA+kWoU/RBzleLOlOIepzfY8PG6wOCtL7mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVaMaypu;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B53606A683
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 05:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75B53606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVaMaypu
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab8092b33so11819654eec.1
        for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 21:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696429; x=1799301229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VTx5gxntbKKfsoVfjEDtGrAwr6b+cGwh35byvV/btpk=;
        b=eVaMaypudMKB6Lz2m+i6VOFhDpc6c21qj0kT0gFuQy6FzNjIPoIHFBMEsRmcUz2Za9
         UaYgzkFsdaU/PBMy8KJhd9rnED6WJeOXzZ/L+HlEdPZi/p3UM6VorMaoZ3F9R6brCF/m
         Mb+JhohP1u9K0+kM9w1h9GWv9wvYfDpTTi0I0zy8zpblWsktetC4FmFMzf7oXlcdutUu
         Yk8GkJi7+XqbMLmvjWwAKGM3y3RV7tpmHX3TCXr52COXFFYz86HFqNxWJicqZtKi2amG
         a5tu34Xxc7TQIvpFIHYS0Pvy5GEZxAYg4VLoJebgsqk8d1+EZiu9T8yBvNeWw2WguWnt
         Wqpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696429; x=1799301229;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VTx5gxntbKKfsoVfjEDtGrAwr6b+cGwh35byvV/btpk=;
        b=v1Pcahm2qsN7BwBXrm10w1EOUlYFf4df16KC9mziQ6U3oJJNrcFy8V2hCPFaAjb+DZ
         GuZH5dP2lHVAYBoS5y7EmHB6s7hKjxFzs0GJ1eezirGr3N5kVYOiAJwDVUHfX+7rrzC/
         LZekUc7MHMASYYlHbf2N72gblQz6TG0YE1ndplvRpsK0Gk8UQUXiAysQlHZU6cipak5v
         pzWne0N/AH3xbHOAefXinERCJ+Xscu6FGbE3aNZp9QxV9qATd/blpx4XfVqr7XPZ9RGu
         IHz4/wNKZ6bChVWSOWq4dZ+eqm5fs5u54cKk9+Y6Dsuxzu/wAur92Yk6PVTtBHsX61Af
         J84A==
X-Forwarded-Encrypted: i=1; AL+hErGLtXED6upiL5YOZgd568nTflXicpiRIpc9kC7vMnE8RAqYHO0McHRcKrIFndiPx95h0ZL3xN35TGfOzsE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0VGJB0LVAcvi1hyJ/Ki/5XFk8e0+F8boZHLM3HrrQfkM+GmH2
	6UrX7crwCMS4gPsw1FJJq8EENLF3ReI20InpUmnC6OWsNt0zdOBx1G5C
X-Gm-Gg: AZFdTZe70fMYBQE9Ifw/oBQaRM0SI3MHf0eudSm3+/YhClYDXaWOvY6p+u5IKn8WPqE
	1I59fwlvAe/X3V4qLvC421eKHvW6cqX+FXtJmVwKh35ikPfnuIUBrdQ6qGA/HvWe1GSG1/k95K8
	YZY2r3B/Yvjf3DE50D6vDtOyTO20i7npqPJAr2cYnBfvckpj8vQye1L0YV8F+o1Dern/n1J+N6g
	PbZ8mcN9Uao7Q6yHbql2embUqh7QmUk+lhXwJcAIeRy7IKZ4ca9B74xNNYSa946msiiNSbtfFF3
	nTCsHp5cGeX0fyV8+Xn5T12bPFaQKZCe1jC1ssk2AzbEHGdH4sPWbfxW3kfaZmL3gMQWEk840fO
	J6fvOfTrF1kYenZVVNhjQiXOPc9T5uIRPMDvpDnvOOCITGauh/Z21Hn2j4q64YgiwD0VHzfZA+t
	5em30Fy6knfr9qrMTQmB82x6XQ+ZG0il3kKamT4T3rquNZKH/LY2jhSRL+TyLv+SCP6hHwwy4hM
	yQgI+igwEUdq2yPx+hS45gURIrgr40tEQOadq5N6GK//QfGBlti0PBRoetI0Z0xK9GjmuLm2lUk
	XMmdRTmWNiFfpvQzvkX3VtrWKcQ6jz3M5eNS
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id 5a478bee46e88-38d19f9e322mr30946326eec.23.1798696428484;
        Wed, 30 Dec 2026 21:53:48 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm115782264c88.8.2026.12.30.21.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:53:48 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: linux-samsung-soc@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] crypto: s5p-sss - free IRQ before killing tasklets and disabling clocks
Date: Thu, 31 Dec 2026 13:53:41 +0800
Message-ID: <20261231055341.2178003-1-0xbeac@gmail.com>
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

s5p_aes_probe() registers s5p_aes_interrupt() with
devm_request_threaded_irq(), so the interrupt remains active until
devres_release_all() runs after s5p_aes_remove() or a failed
s5p_aes_probe() returns.

Both s5p_aes_remove() and s5p_aes_probe()'s error paths call
tasklet_kill() and clk_disable_unprepare() while s5p_aes_interrupt() can
still run. An interrupt arriving after tasklet_kill() or clock shutdown
can access unclocked registers and re-schedule pdata->tasklet or
pdata->hash_tasklet, allowing the tasklet to run after devres frees
pdata and unmaps ioaddr.

Switch to plain request_threaded_irq() and free_irq(), unregister both
algorithm sets first, and call free_irq() before tasklet_kill() and
clk_disable_unprepare() in s5p_aes_remove() and on s5p_aes_probe()'s
err_algs rollback path.

This issue was found with an experimental static analysis tool we are
developing and confirmed by manual code review.

Fixes: a49e490c7a8a ("crypto: s5p-sss - add S5PV210 advanced crypto engine support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Switch from devm_request_threaded_irq()/devm_free_irq() to plain
  request_threaded_irq()/free_irq() since every exit path after
  requesting the IRQ now frees it explicitly.
- Note how the issue was discovered in the commit message.

v1: https://lore.kernel.org/r/20261230175202.1827173-1-0xbeac@gmail.com

Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_CRYPTO_DEV_S5P=y/m, CONFIG_CRYPTO_DEV_EXYNOS_HASH=y, make W=1,
  0 warnings). Reproduced pre-fix KASAN slab-use-after-free in
  s5p_hash_tasklet_cb and verified 10/10 clean iterations with v2 in
  QEMU with a DT-overlay harness; not tested on physical hardware.

 drivers/crypto/s5p-sss.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/crypto/s5p-sss.c b/drivers/crypto/s5p-sss.c
index 43b1482..04eb716 100644
--- a/drivers/crypto/s5p-sss.c
+++ b/drivers/crypto/s5p-sss.c
@@ -2229,9 +2229,8 @@ static int s5p_aes_probe(struct platform_device *pdev)
 		     (unsigned long)pdata);
 	crypto_init_queue(&pdata->hash_queue, SSS_HASH_QUEUE_LENGTH);
 
-	err = devm_request_threaded_irq(dev, pdata->irq_fc, NULL,
-					s5p_aes_interrupt, IRQF_ONESHOT,
-					pdev->name, pdata);
+	err = request_threaded_irq(pdata->irq_fc, NULL, s5p_aes_interrupt,
+				   IRQF_ONESHOT, pdev->name, pdata);
 	if (err < 0) {
 		dev_warn(dev, "feed control interrupt is not available.\n");
 		goto err_irq;
@@ -2271,6 +2270,7 @@ err_hash:
 
 err_algs:
 	crypto_unregister_skciphers(algs, i);
+	free_irq(pdata->irq_fc, pdata);
 	tasklet_kill(&pdata->tasklet);
 	tasklet_kill(&pdata->hash_tasklet);
 
@@ -2289,8 +2289,6 @@ static void s5p_aes_remove(struct platform_device *pdev)
 	struct s5p_aes_dev *pdata = platform_get_drvdata(pdev);
 
 	crypto_unregister_skciphers(algs, ARRAY_SIZE(algs));
-
-	tasklet_kill(&pdata->tasklet);
 	if (pdata->use_hash) {
 		crypto_unregister_ahashes(algs_sha1_md5_sha256,
 					  ARRAY_SIZE(algs_sha1_md5_sha256));
@@ -2298,6 +2296,9 @@ static void s5p_aes_remove(struct platform_device *pdev)
 		pdata->res->end -= 0x300;
 		pdata->use_hash = false;
 	}
+
+	free_irq(pdata->irq_fc, pdata);
+	tasklet_kill(&pdata->tasklet);
 	tasklet_kill(&pdata->hash_tasklet);
 
 	clk_disable_unprepare(pdata->pclk);
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537968;
	b=CxWZVqL8ibS/pf9RSMyRqThl94/ZvayTFlZvcDIuVWY16g/qyEIpmtYIEu0DBMn1fOYw
	 yGpQKRYKlHEuVT/gwAAwIKTF1IJWi8fRm2Xk+QTwRkHKRxAxY6bsNnAboVha3hwwzDtyN
	 ni0k9w1thWRjQTcZN6MGlfjIRK8bPbodgDzwyCcdFOGnvKD+AaeKw/dnd7Ly/wLoSJ42f
	 q6B72i01FPp1uYh7dgbdrGvWfiZ2vxgtETbzeMIbz4zP15Etf2v5Zohosh4VThn1bSNnZ
	 v7bxxqJeBepj7rGmXmLGeY6sLOwkXbuLjzvp7gsbX2cWZ7rUF/BaWSkB7SBtCWcHVXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bKZu2x6ZTfwAb6Ao59CiToplOK/qeB4WkrkPjrs16+Y=;
	b=Z+5W6fnQVxT/SarNU0NPqjl/yvfM/WbpzS7YF4tGVkz56NQegrdTbQYH7KwMYBrXmwly
	 sG9lhCJdxTOfEeWyWdeWMVBfdVw1nrhqQYjTQTM7nqEjZtW0WFaHAOLsC67RUS4YCbHGB
	 fSHRYIU6HOooLnMULLrlGXDa5d2Jt2wn1s3VUILSUSNgSjf2juUon/W4qrQps1hItBPvT
	 BDqCuNCHZA2WxJyapPQV6rRVCs2Tdz92bBOv7bvBjsNL3xCsf3ifmu8AWDjKQcqYOrGfT
	 53mwGQJr5+JGypDuVpmBjHSFNEDGqf+44t3AdNV9y/krSSrz8KmcOplaXNtjHGp2hJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CAjHrQwr;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C521606A684
	for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 09:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C521606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CAjHrQwr
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso39343435e9.3
        for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 01:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798537966; x=1799142766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bKZu2x6ZTfwAb6Ao59CiToplOK/qeB4WkrkPjrs16+Y=;
        b=CAjHrQwrkDVLt6+fhWxsusqD2xU+cIrVKJoRQBsADdOJmdjMf/ozEtTdIOBbmxH6c2
         ssizGlfhxCtotf/Au+TVb/H0CHvn0M3+Il1sSKIWgeItEFA2aqUuj/X7UsLHmQ4954E2
         T/7WzEZdnCt8KaXbpp3rzXQwsq/+kxxKuCGB7bcf5Vxb+PK+/x47Ew2jfaUQCxUl5Pvr
         MQiNf8WTzS3jaWo0Xw7SxEyYnqYmw1RP/gpd0bE4z9u0J4gVq/dYpvfK/SXEDOaZMK+v
         RYh/7Oxd3n8/crZ96k86wgaXx/XuBNmqPOlnLjSLJKR8XofDtZ/BoWfCcnFD5FpQNxEe
         kdyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537966; x=1799142766;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bKZu2x6ZTfwAb6Ao59CiToplOK/qeB4WkrkPjrs16+Y=;
        b=tYJbHyQ737D+7xwnaO2OP6ktqhjE9WdKOSrWxkEbpjt3l396FrBbfbj7s5Wl+UAK3K
         xUJbiOAS7XcQthIKMUYuAqZCLCFSOGDqxIlEbJfsNV+6GZhnObwOaiofkkL0z1VTeU6r
         vLYPTYbxbvOHRuvuh21XpnzL8NNDYbymX/hP/JW1q4cvwbGXGLB82WFHGkA7qcjCb00Z
         m5e0ELPFcRtG28plQ8ZYJoFV+Wd4/xA50YVN6U4c0EkmSiKc6xT+QcIPk5bXsZ3V6iib
         EwAMs/1cS/H5nxCZkFI0lxBFzsUoxxdbl74LgcUwHNa/PUCnseKb7pxa9is3gOBGvJ9y
         7KcQ==
X-Forwarded-Encrypted: i=1; AL+hErG0EqyI6aW92TZCwJ3Ext5j3cP1tyKmiYVjdnNQM8BaU8wlkGilkOsuWV0NehGQHZzAbpgcEOyp+2aXyfM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwK2i5KsAGUtAKA/Y+WjHI9NphDCxUJQUpS22x/aKfbTXjHx2z
	4eZxqc1DSpjjD8gu65eXvdbD99/ik+BhW0hJ0OeN3a8ifLN5VeYhE0iVfo7qgV24nAI=
X-Gm-Gg: AZFdTZd+yFsUTVxGzWU+GsCAkRDk860wZhcJCtb1K64vRgpE32h/DVu0oqHkjEOcsXP
	iXsRCzIxVgGdWJ+YiNkAshQ6G7KbwPfOD0Yq10zMFNlnaeiE920Z/LMGcE0gbMfBiJSmZGWlfkS
	K3engoGaUpUsuPiyj69I86BQb7/eHssvUpXeGbuXc3KKNLN1DowejJVcWWv5UpbcCPMrkWlj9s8
	mXvQYq+nRA7hQhf2/8RV3aVzZPGdGuQ3LwGNsiL8R1E28G68BHRDfOVNJWtBkRU5K9UGaV2aZgQ
	uPmlixW9dRH2KsuB8Us8Ul4gCU5V8Jq5apdCUdV/w2RVMVYaRFxz6ZUsAceCHYyZCdGxlQBECuP
	TtEVXLdRbYXj8cVG7TZvIdC8U+FB2SfchOpPRvzKLlr8fqMgIMlZJbHofYsBhgCdRCOzZtmjoyK
	qodewL7OMNjcy7FwrHBwhyC7OBVldnrr8rAql5Kacl1tCeN+ykRYz2/fjp5To5IxKhE9Rh1YbBc
	E5ur0Kqhb6C/OyheiPtnrpCgjEOu++LRjZMO/z31wV1Gr/XMNptwVhKtsDkuoPcuXwtu7ivx3GU
	sqP3A/5xO+EC4yumdktbCyCsEytK+r/ZAIVXpk4kUGRLKxgzfdv9dt2dnpvldir3+geT
X-Received: by 2002:a05:600c:4f4a:b0:4bd:b570:c596 with SMTP id 5b1f17b1804b1-4bdcf8ba046mr370057165e9.11.1798537965914;
        Tue, 29 Dec 2026 01:52:45 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm560255425e9.13.2026.12.29.01.52.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:52:45 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] crypto: omap-sham - start the engine before listing the device
Date: Tue, 29 Dec 2026 10:52:46 +0100
Message-ID: <20261229095244.299598-5-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229095244.299598-4-jmhautbois@baylibre.com>
References: <20261229095244.299598-4-jmhautbois@baylibre.com>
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

When a SoC has two SHAM instances, the self-tests started by the first
one can use the second one as soon as it is in sham.dev_list. Its engine
is not allocated yet, and crypto_transfer_request() oopses.

Add the device to the list once the engine is started.

Reproduced on a BeagleBoard-X15 when loading the module. With the fix,
40 loads in a row pass.

Fixes: 133c3d434d91 ("crypto: omap-sham - convert to use crypto engine")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 drivers/crypto/omap-sham.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/crypto/omap-sham.c b/drivers/crypto/omap-sham.c
index ef9fd1fcef22..8bb1207c8214 100644
--- a/drivers/crypto/omap-sham.c
+++ b/drivers/crypto/omap-sham.c
@@ -2062,20 +2062,20 @@ static int omap_sham_probe(struct platform_device *pdev)
 		(rev & dd->pdata->major_mask) >> dd->pdata->major_shift,
 		(rev & dd->pdata->minor_mask) >> dd->pdata->minor_shift);
 
-	spin_lock_bh(&sham.lock);
-	list_add_tail(&dd->list, &sham.dev_list);
-	spin_unlock_bh(&sham.lock);
-
 	dd->engine = crypto_engine_alloc_init(dev, 1);
 	if (!dd->engine) {
 		err = -ENOMEM;
-		goto err_engine;
+		goto err_pm;
 	}
 
 	err = crypto_engine_start(dd->engine);
 	if (err)
 		goto err_engine_start;
 
+	spin_lock_bh(&sham.lock);
+	list_add_tail(&dd->list, &sham.dev_list);
+	spin_unlock_bh(&sham.lock);
+
 	for (i = 0; i < dd->pdata->algs_info_size; i++) {
 		if (dd->pdata->algs_info[i].registered)
 			break;
@@ -2101,12 +2101,11 @@ static int omap_sham_probe(struct platform_device *pdev)
 
 err_algs:
 	omap_sham_unregister_algs(dd->pdata);
-err_engine_start:
-	crypto_engine_exit(dd->engine);
-err_engine:
 	spin_lock_bh(&sham.lock);
 	list_del(&dd->list);
 	spin_unlock_bh(&sham.lock);
+err_engine_start:
+	crypto_engine_exit(dd->engine);
 err_pm:
 	pm_runtime_dont_use_autosuspend(dev);
 	pm_runtime_disable(dev);
-- 
2.47.3


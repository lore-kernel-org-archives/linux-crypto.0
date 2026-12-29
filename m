Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533746;
	b=pzXoQZL9ciqXzoadBSwp3FTiJo9AUxLPU2pr3wzDjY8beDs6qHn8yw8m6k1vKoLkvy3U
	 k/QiG125lw+sGI//KVxwmXFOMu8GxQS6MjeeqTYE+rvC9oSxrgjgTISwRkx8kKaqSQtZR
	 /23s8k5MXKFalAHgbUwdLlld9t8AOSonZlDW1Jf/r2za9cyi3ipsRO1iRl8H3vE8gzNDS
	 pFEJjub4Gc5m9Ibw5iaKeIlipn2AtGB5SUL9/6Jz4d/UD9Vug+LVnSzjk5dwblmtO3uDG
	 kw82OI05b1JVOiDXZkSDS0XeRxomKchT3zt7iSy8tNlB1sMhDanVDaINlN7eL3go64Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eZmfTsPmeTLz5rJjKcx6CFW9LQB/2hAqhXA0nQuzLgQ=;
	b=tAJ9GHvCKTIYWYX1/umAWln5wbvhPDhufQG3FZQ7352Gmef039fuGmkds14w/0dr6AfB
	 jXnwB2z6bTrzUc5p1EaehlDLkzT1uC/R9Kb9KlNpP3m27ffmxXBwzNWltNkpHtC0og7FZ
	 LcltdlANFiYFHydBM0PQN4BsFvN+vLb4o1nkxqI9L4ICS3DoA1iBHWiVYYnHhsh+Vsyr0
	 GW6vWWQuSGZWbwM6FYZRTFbZHtNRncwE8ImMPkI0cFtelEBYGE8FWXQ07MW1bDSGI1i2V
	 yFNa/qdf+Wacx643ATcyvy1E6Y5VQnfrYiCMEkcsWwa/RihAVk0eEUE/ZnRJKZQSqKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HEDSAaJZ;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACAB606A335
	for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 08:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACAB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HEDSAaJZ
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f157907a7dso1722942f8f.2
        for <linux-crypto@vger.kernel.org>; Tue, 29 Dec 2026 00:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798533744; x=1799138544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZmfTsPmeTLz5rJjKcx6CFW9LQB/2hAqhXA0nQuzLgQ=;
        b=HEDSAaJZBhEY0/AlS3WO9oTwQbg98DKJtZfCUhoHaieAFnWUSz+dd4vv1Q6BKYqWMB
         3otzWEM8XO6YXWQj0/dg45RSIj/QWpYqWEaUFT9Buiq+4rv3T7PcETK8Xyi+GP7m9BuE
         nN/4p2OJyEN91d7ZOZlDI4znRuN5uineWa/7pNxA0HdewluhV/3TCMbANmpmctpoHlTl
         kToOwTo9ioG6KO5aPfo2hs8c5GQOIiUbjn2YdEAXvMJg3H/L1mRguEe0ajxj5Q3o8qLy
         wc+pWGdg6lpxY+Jj1NI2tyNXKijIVtZ9gDtFdqpyl22MiyzgL8hKLyCBWHz8UKUDKs6B
         w/0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533744; x=1799138544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eZmfTsPmeTLz5rJjKcx6CFW9LQB/2hAqhXA0nQuzLgQ=;
        b=kGDOlEpCSL6x63S4oteJcEBwlK3e+rvnkNbFCkNcQiSMN/t4PXxLld6LMtBjHt2Uu7
         SUCwNrkRrfo2TH5qhcBy71nq56JzfokVEpRrdXOmBa08cN3lbd3YYe0nw1m120iukNeT
         cP0ViGDABmQeBq6IWEG5yxdZIshX9fU6eag9a3x1mw5cRQxLzm5FPjJUDL4njii6dSMQ
         RDdyVFEksN5f0Sd8p1HDxO+E++1z2Bn0tj2mO+Dwi5tVx3eRZw/j7CgtQjnetQMGrAL/
         0lic86NaNnUeAsmyn5RbZYgJ3vWh9RJ7iUIx1ETnKXeS0GAkMlBoAXDupvh/gk7pFUIv
         1A7Q==
X-Forwarded-Encrypted: i=1; AL+hErF2/o2Z9HmjVgEDHh6CLxJQJVgeQH8+hcBPfYF740ViojU3AZLxMlUaXSbQCdEUukV4odUc3nGeiHoiwEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAZa7y9tpkjz7b9BTEVvqLFUexth2ZEJFzVMXbBMVvsEWv3nK4
	/Pk6/zxGpmwmYwZeC/wY+0XStG28+dXVb/NjuJcO302U68kYYLkkZ3Vkc59eeqkDXRo=
X-Gm-Gg: AZFdTZf8Gu9qONLbe2eFhJPTHiwLs3OufVdL6dav/1xzsDshjzNC0YsV6nN7LNs4qMj
	c/sm+Na7HHCQQv0qDuB+4bYQXrl0ZcCarm+Hvz+yKtsN1a2ABnXDJ8/b7JYfEdNxFToEzLgchR2
	qQRufKbJA6OADUDQv2Z6edwlXuWBfq8v4B9BVvlM3aHwQkNCf0sZJ2Fqewrb6hegsCrtRvrIExq
	l8p7q9yAE4GpYAcjz38NLsHwKEKURRkyck/XvYenX27wq340pMJhnRHxbvIdkKqxMm2JmirLUV/
	62pfz73vtFeNjVzthceqGc/Lu3NLB3Y1GKeE6wxThjibSrQC/+DSkTjFFENLSV3ePr4VwA3NgU1
	P41ijrKzqtv+y1r7m9yLpOhgvKM7S7QbFWHVfxKOajNjMh3tBSJoz3hFQHohR4tjc3ZGjCEOW/m
	M6bX1R8pq5xAKrfqEQu+GCnn4NdqumlRt4Tg8UsIlMBwbyNDDfBrip+XkCgfSzTOffoZvQWPDvE
	6FMYZfjMDf5f4zZcOTS40gQDGWiQee0SuF0ZDysTrugC607Rg/XGfSI+YWq5cHRoB7OGVd4xBKp
	E4nw+7faZghem9QoRzAom3QYjqw0DRXJlvCyaQjZqmDppnidUG7OHOpmxBK78BCB4JkmLQ==
X-Received: by 2002:a05:6000:26c6:b0:4f1:5b2b:5a33 with SMTP id ffacd0b85a97d-4f15b2b5e73mr17879798f8f.6.1798533744426;
        Tue, 29 Dec 2026 00:42:24 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm39350605f8f.36.2026.12.29.00.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:42:24 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Iuliana Prodan <iuliana.prodan@nxp.com>,
	Chenghai Huang <huangchenghai2@huawei.com>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] crypto: omap-sham - resume the device before preparing the request
Date: Tue, 29 Dec 2026 09:42:24 +0100
Message-ID: <20261229084222.252318-6-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229084222.252318-5-jmhautbois@baylibre.com>
References: <20261229084222.252318-5-jmhautbois@baylibre.com>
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

If the runtime resume fails, the request never goes through
omap_sham_finish_req(): what omap_sham_prepare_request() allocated is
leaked, and the flags left in dd->flags can make a later request free
memory it does not own.

Resume the device first, so that nothing is allocated if it fails.

crypto_engine stops after such a failure today, which hides the bug.
Reproduced on a BeagleBoard-X15 with crypto_engine fixed.

Fixes: 133c3d434d91 ("crypto: omap-sham - convert to use crypto engine")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 drivers/crypto/omap-sham.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/omap-sham.c b/drivers/crypto/omap-sham.c
index ef9fd1fcef22..235ad40aaac8 100644
--- a/drivers/crypto/omap-sham.c
+++ b/drivers/crypto/omap-sham.c
@@ -1066,16 +1066,18 @@ static int omap_sham_hash_one_req(struct crypto_engine *engine, void *areq)
 	dev_dbg(dd->dev, "hash-one: op: %u, total: %u, digcnt: %zd, final: %d",
 		ctx->op, ctx->total, ctx->digcnt, final);
 
-	err = omap_sham_prepare_request(engine, areq);
-	if (err)
-		return err;
-
 	err = pm_runtime_resume_and_get(dd->dev);
 	if (err < 0) {
 		dev_err(dd->dev, "failed to get sync: %d\n", err);
 		return err;
 	}
 
+	err = omap_sham_prepare_request(engine, areq);
+	if (err) {
+		pm_runtime_put_autosuspend(dd->dev);
+		return err;
+	}
+
 	dd->err = 0;
 	dd->req = req;
 
-- 
2.47.3


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154461;
	b=E3JH5fvmzwrGM8+5HUfLW/MJfi6MoJgERB5aZhG/DBWnnML9eSQ1LpLxmpm/IimqoNs3
	 6lswIRZGSw6ZIgzERAS5xaE/2n6CZAeC9NBfRU44uykJ7BUeT0EN305I7hZo5rvo63Ezw
	 D6vMwXzIh+mGzLSOamuUc0XM0OUWaEnj6K+DtUh7z9SHFJFhjihTlxFQCcl47HP5ZIFE6
	 hj1wOMvuox/IxMeLWC99J2jgW9LIXIWazw3I1k8/l77OUDdtohfW8skgjAkRhB1ZErXU/
	 q/ZjW1ZSp5JhHcjBSckwhIKDkfYKioaQndpFD9uqVXSI1y2lXpTBKR9+gP/Q2Tv4MVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CQhmB+477+cRN5EgSUEhIBV7ejyzUpBvUvkgqUZg/58=;
	b=olWhL65rVHmQj8GvpwOJ/voo6fD9aw9vrsC2pT7J5kQUE0e1LzbtCxj1MUdJicY7DXmQ
	 zcpI+QWAS9dgr5bAGfQtR6oIfl2+SFXQ9HELAiEWN1v7oq7s+9PHK7w0ofKphsfxR7fqa
	 JGUSNbFkH0J4Wn1+NSrcg/jZdsWnJr4gO7L9CsnerX+hhYtuL/jXcdlT7bu9y/MEvXkA/
	 UL9Z3DlDk+yDHYpc2A1aubHvcjsDnpVuB6xm4h+M7onkljB85z78UiLHY9f6Gij7Z5dkd
	 38V+UrcSZSCTE+39QQyW9J7BJ5DWDuQfJQWlIgWwosCt/10OJT6xjp9o6/XEztzy+VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2BcFj6D;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20472606A31D
	for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 09:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20472606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2BcFj6D
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f49818eabfso13618055ad.0
        for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 01:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797154460; x=1797759260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CQhmB+477+cRN5EgSUEhIBV7ejyzUpBvUvkgqUZg/58=;
        b=p2BcFj6DjZ9fD66beYYgFjXgbFqJ566est/lCqn3p+lwowExhj8mJws24OOAJiNf6r
         rzdqEMaaVtAJnB2h5OrRtvtnBDrjQVhXoSE/4LIWMgtbbatq0eyMYvzAzT4BALH4KDuW
         6dZvK+jnF0fFSupV7g6/1fOS0HTzPLtBjXq8LRXRT0KJF3O6hbAoaaB4b/jBf0x1+XN0
         BbriGJVLNCUDbSLYfm4bhLjxk36U0Q9iuOiQOusemp9IER0/eYM9HOlyIW/4AWYz4aGt
         e6F4FBF/gAUh/R+jtMb8i94kVqwMh5yb3DFKony7XDvUfJJiNFuWaA+pWGDdySrCpspU
         0cBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154460; x=1797759260;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CQhmB+477+cRN5EgSUEhIBV7ejyzUpBvUvkgqUZg/58=;
        b=InboJ8ZYJc4cnquXwvAZUPNAP4IQgxTG7+QR5jn7WMN8nXj4e3a3j0EBl2Qn5A4q2D
         EwYEtC7qovfoOq8Qa/HkHmxq+l0b909mLVjxoISOBQJNQjz1petrxD7u4gPvrkI2ul3d
         fB7qjS2+T2LHx5nW3HLRU7SrMfy491XoVfjjJVEkqPp9TXpX2aVNN1ajQ8sYI67B2z1m
         r1jzk53+kM7M8BjbX9JfwoblKpe++Y2PBJakkwwHYCCcWoJkgW8jabccyHtaR5rJmcJI
         zAvhFaGZE2/yHzopMcsbcj4A+fF4AmXeA62hFyj5BhugcABlm1m3+fCuMGpEvRmqwnZT
         aC5g==
X-Gm-Message-State: AB4q+uGZYw4qfhLf23muPC0A1wH1mjV6hPN30X92nrp3h1w+oO+1ilpa
	YcybeGymNYjwH94SdeSc4EvGQO2BwdUoGhdEkaSWXO9lgvv/m6aiXYKX
X-Gm-Gg: AZFdTZeLMVDaB6rJMTb4lrrP1aLC4pvNuytnUFRV+CPTwPOyQKFgTXMYDKHSUdXFi1p
	uTMLdtz7B+FiVy4yQEPUXJVSw7oJfWpeTijqzQQtkEJameskucKRvvX61N/pzHWenk3cAzLThts
	NCXA+GK/+Mrg2yPPNbcZCt6t0f7lRSzvr/9r+dDecCMRiPcC6p60gqwbeKQCVDIat1ucgBnE5jL
	glm7arokSTFOd+o4uB88xjgnTfqZ/NvvNCB3Yy0PCi3YZtEli0G2D+wM+UCygpnptU/JcpUrQZ/
	kRM4R3vxln2RFY0RB0vcT374W5ss9z2nx2KolMkAkmrEZ/oMCGfiJjRyxpKpQmPiay8xQ6Prw3R
	CE4MNoBbMu6ivxR0LFAPeLgotdiGwMuj7bfvyRxBE/plfMkeQ2c+A9rV12iRXaQlRiCiFLZi65Q
	7RBTL/BQV7tIWjXDvxLbm4rsGvgqznFdwiA7bdCwTu3oBa2aWFF/yneRfggqVN2u12HGySM/V5e
	PCZoeFhaZBphMdzvCF3MHgKorZ0Js0Zlk/I8aB4acT386xkb3Vj8c3k4rlxVwK7x5t9tzYmgbI9
	rHKqverEJsC4zNDsZfBTs7h+w+GhNvbfwXJgaY5aA41e/AaTqRfD3avpG3VWWrTX/WSvfSr9lbM
	CL0dAig5lWZCIVuARR49YE0cGbHARoey+mvW66QxJBYedL2bXKU8Ipt7tH+wOeuOFJUfB4rwAbY
	Qwj2PTGNxbb50K5/pM5aGnNmO8bxu4l7uIiFtBeM9ZsH/9cYT/WQd9HOHLCo4=
X-Received: by 2002:a17:90b:4d8e:b0:3b4:9d6:5be3 with SMTP id 98e67ed59e1d1-3b8e9fdd2ddmr2100770a91.11.1797154460449;
        Sun, 13 Dec 2026 01:34:20 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc42d334sm5782898a91.3.2026.12.13.01.34.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:34:19 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v3 6/7] crypto: amcc - fix the inverted AEAD error ratelimit
Date: Sun, 13 Dec 2026 01:33:59 -0800
Message-ID: <20261213093400.3369899-7-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213093400.3369899-1-rosenp@gmail.com>
References: <20261213093400.3369899-1-rosenp@gmail.com>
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

crypto4xx_aead_done() prints the engine's error status only when
!__ratelimit() is true, but __ratelimit() returns non-zero when a
message may be printed. The errors are therefore dropped while the
rate is low and printed only once messages are being suppressed.

Report the status with one dev_err_ratelimited() call instead, which
also names the device, and drop the driver's own ratelimit state.

Fixes: a0aae821ba3d ("crypto: crypto4xx - prepare for AEAD support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/amcc/crypto4xx_core.c | 20 +++++++-------------
 drivers/crypto/amcc/crypto4xx_core.h |  2 --
 2 files changed, 7 insertions(+), 15 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index fae400ca27d2..c5bc32e841fe 100644
--- a/drivers/crypto/amcc/crypto4xx_core.c
+++ b/drivers/crypto/amcc/crypto4xx_core.c
@@ -585,18 +585,13 @@ static void crypto4xx_aead_done(struct crypto4xx_device *dev,
 	crypto4xx_ret_sg_desc(dev, pd_uinfo);
 
 	if (pd->pd_ctl.bf.status & 0xff) {
-		if (!__ratelimit(&dev->aead_ratelimit)) {
-			if (pd->pd_ctl.bf.status & 2)
-				pr_err("pad fail error\n");
-			if (pd->pd_ctl.bf.status & 4)
-				pr_err("seqnum fail\n");
-			if (pd->pd_ctl.bf.status & 8)
-				pr_err("error _notify\n");
-			pr_err("aead return err status = 0x%02x\n",
-				pd->pd_ctl.bf.status & 0xff);
-			pr_err("pd pad_ctl = 0x%08x\n",
-				pd->pd_ctl.bf.pd_pad_ctl);
-		}
+		dev_err_ratelimited(dev->core_dev->device,
+				    "aead error status 0x%02x%s%s%s, pad_ctl 0x%08x\n",
+				    pd->pd_ctl.bf.status & 0xff,
+				    pd->pd_ctl.bf.status & 2 ? " (pad fail)" : "",
+				    pd->pd_ctl.bf.status & 4 ? " (seqnum fail)" : "",
+				    pd->pd_ctl.bf.status & 8 ? " (error notify)" : "",
+				    pd->pd_ctl.bf.pd_pad_ctl);
 		err = -EINVAL;
 	}
 
@@ -1349,7 +1344,6 @@ static int crypto4xx_probe(struct platform_device *ofdev)
 	core_dev->device = dev;
 	spin_lock_init(&core_dev->lock);
 	INIT_LIST_HEAD(&core_dev->dev->alg_list);
-	ratelimit_default_init(&core_dev->dev->aead_ratelimit);
 	rc = crypto4xx_build_sdr(core_dev->dev);
 	if (rc)
 		goto err_build_sdr;
diff --git a/drivers/crypto/amcc/crypto4xx_core.h b/drivers/crypto/amcc/crypto4xx_core.h
index cdd40bb7d254..a8da46f5a44f 100644
--- a/drivers/crypto/amcc/crypto4xx_core.h
+++ b/drivers/crypto/amcc/crypto4xx_core.h
@@ -13,7 +13,6 @@
 #ifndef __CRYPTO4XX_CORE_H__
 #define __CRYPTO4XX_CORE_H__
 
-#include <linux/ratelimit.h>
 #include <linux/scatterlist.h>
 #include <crypto/internal/aead.h>
 #include <crypto/internal/skcipher.h>
@@ -100,7 +99,6 @@ struct crypto4xx_device {
 	struct pd_uinfo *pdr_uinfo;
 	struct list_head alg_list;	/* List of algorithm supported
 					by this device */
-	struct ratelimit_state aead_ratelimit;
 	bool is_revb;
 };
 
-- 
2.56.1


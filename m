Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412064;
	b=Wk10jjIBRBiSjpgW/cOUdctvhNHEQDrPnwDKlFTJ6OdUJGeMRekqR8NCWTHIZcHoWzHC
	 FJ8U4Ac/2l7FhvIBScRjleFm+Jj/VQA9BwAwbVTUBnQlMWCKv/ztcN6rHRwL8lWJikNaa
	 esjk8Er47/wYsEKK9D1aCZ2qgPjffIc5Wfl0DbHUpHOtbX1AwRSGG++Rn++m4/lCDQiNA
	 M06l5F28C3ZByZd7vDmmPwpNo9SJyDv6VYKg9wF17TJR/SzUiaaRGR/nBvj+V/+kk+nB+
	 mcz3ADbxVIvbdwAOWax++3dXrtk0vHWNXNKB4tcgx0oB9S3KkfReNvPEcSlsdvtk48A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PD1XtUePZteFgzSbBDFy9fxqTGhXPxflqmJiVLY/+4Y=;
	b=f9fRvJEmnblI+AlB5lXAmnoGuAtaarY9IVFKzlv9//d7XH/fViFs7oXHHGdzZOtlrUmG
	 siyzi5l0hU0kUxVEWYGb8wJktCa5eV+ibK6cRnmY4dsi9lp++3sHWTTxkbgWyJGihso1r
	 GTnYAAecD/E++DRn9bbTNH92wi0YJC6t+zpNMknCv2dB+I0KXk59aXKhmOb4JEQPB0mzQ
	 18KLYOuo9+/VIb16Gr7j7FCwpLPaOIjbDKsDss8uH3uQESRwZrNMotCA09pACNHEuDb/G
	 d9gQQkL29L8RInggGgDIM7UcfediFwx/PuumWv7Q1RKADsJ3iDP3cXK+pOBoAtuXW9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TuQfrxYv;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7FA606A31F
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 22:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB7FA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TuQfrxYv
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab58f2d41so11494271eec.0
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 14:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412063; x=1799016863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PD1XtUePZteFgzSbBDFy9fxqTGhXPxflqmJiVLY/+4Y=;
        b=TuQfrxYvgyQAwFc+PUUCLM9A34yA1WZQI3n7P4UJ220d+Z7SPfMjHon1I4EEtXNGWD
         /y/M7S8szO1TboEamVf6YYnLcqGbhdFZUDaEbbUOd3xG0w6cCAapL7G4yZ5OHWHLtY3n
         WlPe2k8vtbIr09BX6BkDsuy+msCRb79wVttjxlAMkLjfkBi0GM1jyLA2ywGd0WPB8Mjs
         p8tv4JCrjyK0zSOv9uRkwdo+S72hvW2Dq3ubtoi9COa8+OTu+mBg5jnZY7BLakPT0rke
         tlnJKv+U7XRfPfOuZBXr/FV9e9KIvkakYcVI0KJLfUJxTYNXSf8ekv2XEN+b/b5S5sks
         K6ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412063; x=1799016863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PD1XtUePZteFgzSbBDFy9fxqTGhXPxflqmJiVLY/+4Y=;
        b=GRXAuOxzHpq/DODAXGdVfO8+e1y2WdbYp2NDD+VqpT2ry5Vjw0p6qHqnDEneu+W5UE
         R4eWzlB6ms6l18iXRc6Zyb4EPgz2RyY/x5s5bJtvnrtaG1xEfe0CLDk6NLw/etb57QN0
         Ir0D3od15ifulQthvSQQaHVtEX12A4C8wmhlfDz7aU7ODk+5uq+PhEIuA3HgObC6F2qY
         KN5ArvV92JjyZcK6ntKWNumH3Jg6jZOQa4+tPENwcQw60u2oSOjnHouvavtjZiHk25iI
         MS/fqj4jUdJXkcATuuiLTeoN1vFyy+WXIl9366urcTLyZv+VGLBxDVSI30UNatqhNKE3
         z0Ug==
X-Gm-Message-State: AB4q+uHhPkLzm9FJ1KWYVvfCOiKZWGsF8rSpdsIjzlmPe6kGzlQIjNQL
	j0LCoLM3pGYdsju6AfK0qXaoA0+Q1ZQ/c53iCzlXa3wSD2MFaJnlkh75
X-Gm-Gg: AZFdTZeQLNXh5wzKZOZrnT6bKB5gb61lIonsGWSjeSilu+4naWY7rEaPpX0ITrNIZnN
	2G2b1mzaoa1RefSGdiwMGg7otmtBA0LOq78qGyUV+nXwxm3Bi1uGwrqZPTGv37x3MsXFHrNOfgZ
	uK1GtR06WdJs7E6Q2sS7uLW7uhVW+bN5m7rVNVzrA93PPGevWViKm1HJdgADIpxRPNcgoZAPzjv
	jl3jhmlfRdOFoQcGFRCeUkG8E5m8UKsZmqG2STZUlA4bIS+MJdexweB63zbqfzjuUI2Bjq6GQxq
	Kem2k7qNPRhuvw0Uxe4jvagaulJQl12yPzto0hhPlS1kaayqy5suZoQpclgUymHW41V/MHIHfE6
	8AIF+tjdUe35kcgKqPH/BnSS/gwtLtx0laHuHYDXMFZAEomSj+MGB3GxB38ehOhoFZ+9NtbQUbC
	NWf+ydNQB28KucrWqray2QEpQhUEJYmOZxX4UW48cuEt8eJ4513kZeYR7wCVVl66xnoLk3HPoTO
	CXhi0p65Ge1RqWLvoHQR8jpLs6erTOQ53dxLgup33UCttWZNdsol0brJr2rrG/KOb843X/pqJsI
	kxpdhzoGMrhDMUIm/Y+XnklknkrBtPgkS2LqdMdyNmMiH7OD6IPjEmzdW38bEjDFCkgc8sXtqo6
	u3jrLWxoLajLSObbjB50YbqjQ3okciMfxaz4XxQ00niHO8lG3AApLDUn9HvSPOQJipzJnGKfZLg
	BDyen1RqaQGRcIGP0xZ4OPlHgZ7Ehm+BPZGW+/8JWEabVjh84m7EAX0h6fmpU=
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id 5a478bee46e88-38b27896b1dmr29663707eec.8.1798412062812;
        Sun, 27 Dec 2026 14:54:22 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm21165178eec.10.2026.12.27.14.54.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:54:22 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v5 6/7] crypto: amcc - fix the inverted AEAD error ratelimit
Date: Sun, 27 Dec 2026 14:54:11 -0800
Message-ID: <20261227225412.63191-7-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227225412.63191-1-rosenp@gmail.com>
References: <20261227225412.63191-1-rosenp@gmail.com>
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
index 33fedb4dd5b3..fce8cc03580e 100644
--- a/drivers/crypto/amcc/crypto4xx_core.c
+++ b/drivers/crypto/amcc/crypto4xx_core.c
@@ -590,18 +590,13 @@ static void crypto4xx_aead_done(struct crypto4xx_device *dev,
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
 
@@ -1354,7 +1349,6 @@ static int crypto4xx_probe(struct platform_device *ofdev)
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
2.98.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798244856;
	b=E7kizywlCAaM1tWzs7p4cqmsX60ZDSk2DhZWNGxEPLg1Zf9NLmNIS2BNq0vORUduBiDU
	 rkIIlTyto4sJ2gnj10yF/V9CRybHlnYyVQ7ejL8tCd8NDXvcvhpiTAPcAqbbDY1AcaXhk
	 r/nHQ7WVLLjRzQxYg079CmUtYKWw1iXcnzC6azxWjKvhlPsnRXCVCYaErlClILNZEhq/Y
	 ik8QeV103Y9dRrVF4OEIVBmrUXgNmmfcZ4jtDocgUmC3i4St8sMkegurhX3XbPc3Wlwhy
	 zhEEDAULQetrW2NXAjLSM2KDR/ETxxKvUU7q0MCIBTVIdMYHsg1Fk0OJ2oJhyAvlA5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798244856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HRv4+7L3ZjHVuxOksXRoLNke+nJdcf+DoYxq1bpe6xM=;
	b=V8mn5ovcgQdFTFBZr3E+TlU9H00BzqJTExgTNZ+PM8hn6m7G6WwInanOKgt04cxY1w3g
	 UWZZge74DKDBzaMgTfc1Yw/Y5Dfy41FBYQEku1N+Hh2Wz0BQc6bzLyU3ZY6+I0aIFTM+v
	 rc8v+D76j6dEAE+rYhMtMjJynkJDLcWCGHGy0fc0URQMGKenp6oZZJjfRiNbLXxzH4peq
	 E5nL/7cKrJBOhr31T/t01k3csReOg+VAQ5bOVVJqGM933ya7eDUJq2Eda8ezMx0laOW5l
	 73uxzfAb+ezw7Dpq/44KM/7WzABmT2HHy0spIGODOsqawntWVdaYBkNA6shU6uR5NZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nr5wAktG;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2F5606A323
	for <linux-crypto@vger.kernel.org>; Sat, 26 Dec 2026 00:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E2F5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nr5wAktG
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a2a394335so5041312eec.1
        for <linux-crypto@vger.kernel.org>; Fri, 25 Dec 2026 16:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798244856; x=1798849656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HRv4+7L3ZjHVuxOksXRoLNke+nJdcf+DoYxq1bpe6xM=;
        b=nr5wAktGUt6wbVuflWKfObe6FDRQs50URHG2I+2VCp02vW4rXq603jOrDE3sJheJFo
         SDbWMkp57r0Q5vf1mO6qBYVVI2M5qI5FY52Fr0j0t4MgshOAgRNUQFXn62U084ssNhzo
         TQr1P9lPRVt+aKErJly2ji9+2Y/3tj3jXnaWq8+ACFHGbtkg4OTHbxCUegroNmWIDrxA
         3An6ty8yayYQkGoYGTwlEjMi6qR3GA/iaQtgGub3wX0fY+Ril0eVy0GiHsrySkV/2fRd
         QFxLHLEz0Lpxkm9G9ypoFceiGPwEP916QvLWy4eWOAL+Eln498M4b8/vaGDnwM+5heIc
         i/EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798244856; x=1798849656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HRv4+7L3ZjHVuxOksXRoLNke+nJdcf+DoYxq1bpe6xM=;
        b=Uzwm+j2C0e5bSf80gbXPUnKtsf9WSUPxOO45WWIMWAI+cPRxVa2KPMH6Oq3BxR4u6I
         9cRIpadMt99J0aVqdk1gxXsXonbPnbDRHueW7pywIbxpLQTKMyBMC9kXNlPw43ZyplO2
         Ly5PrqouyN61Oo+ZfTbRXPSqa3sD7SY4sXZJzJuP1c0eD8ateFohZgMBDtfw7MGyWNyn
         +ufxfbGqBwfOovWCpEzAdlYtohlBVPZw6H1eI1DuarXLx241JTAAJCS5MBLJO1hnTL2k
         uanBkH8FvfJXeFsZdr4nUGZM/uY/iHZbwVCjSJy5q53XhZx42RrxyLB2jGKx/1Yzlm+v
         JBpw==
X-Gm-Message-State: AB4q+uHErlzZm3TxHhZvHHKaNbkDbqAZC9QIFL0PPgui+IZzgVVHQWNd
	1s0N/bwz3bN52LEef7rgUs86GjYtld24LBKZy/cqptZeAyp3qUVmV8qQT7uSCw==
X-Gm-Gg: AZFdTZdM5kdmYsMi52uTUWcDQuac3HrdwCHdYDQ3Gbuo6ZPRUvjdVJJViK2Ew8dSqMU
	KXj6b/VcBUS+6mQna01TriJpvzlTjp0iC9Sj7QWzV8kylS8Dl4qGbkQ3nbs1XTPOPjKNbqmbq0u
	os8hAjPPoJrXcNTv+fGHaoEcmpKe7LwLz9IdbD9+t346XzAFKUEjC+qz1Q+U/0WY2/ogEiqdieG
	267SG0LXMDuFKo4OAhuG/ajHSoNGXxG8Zc3GxnhTGXPUyhF/xOT9Dy4nVO6Bc+fvmfRIULefqkJ
	qiDe8RW9zwCafUEjSGW9cVfh1wx7+doETHU2Q9C0NJeG7FVB90TAViRKKV8t+TrozhkVlHVHZjG
	hpHG7mWSgNlm9sRGZ2a2dC+xqqRV1jWen4jk90ijPziLhI7sROwkyRkg6Nyhf8atHRnWpxnmoz1
	jqEijgXxuLxN7MS6DpoPCl4cgfUnMtoVjAyKqv8lErplfrJ7lq1752xrkKcj+H78pogi/K65vEK
	gqinpdVzxSxUTHLz3J5rqENF2wSxZ5+5c9LcgxajfcTNloc9GLeHc+ZMQV6GHG8VxUX7s+R4zmS
	4OWaQ4NlQSE8mytxWSZvGZuNWtKYYvL0jqu031tkX47OjPn274JWKLjHmm99HVcZp8FSHrE20Zk
	1lvQYfZ83UWp7vfoxVodrVSMd19SG/X+ln2Tr5w+rTMGyU5UvQgTvTANOwaKkmI/ush4+xtWrug
	lrBmJIeK6GcNrEa8Ga6UhoXEkaivAYW024Qh4RD22ekwGldpp6HTCz+iQJYKc=
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr14533119eec.22.1798244855643;
        Fri, 25 Dec 2026 16:27:35 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm2396755eec.26.2026.12.25.16.27.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:27:35 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v4 6/7] crypto: amcc - fix the inverted AEAD error ratelimit
Date: Fri, 25 Dec 2026 16:27:22 -0800
Message-ID: <20261226002723.794376-7-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226002723.794376-1-rosenp@gmail.com>
References: <20261226002723.794376-1-rosenp@gmail.com>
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
index e70a44252fde..ab15dccd4530 100644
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
2.56.1


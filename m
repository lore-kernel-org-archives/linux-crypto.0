Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029363;
	b=RJY9KEq3aVZZ4liqySflcVS5CasXkhDM7og1WBvB0JM+4fBxHXmHcvp+CL3eQeufssXX
	 rc43cqu/IC/kBQkwl+4Cz40c1zDilor31EQSMO7cnfYA5P5HCIOGZvh6YnaFeGUhZcG/P
	 jjVsdWyjyH4CXCXmhX+VIBueDTa7ZxmH41QnqnAv2JLA1QXTbhDvYCevpqOrXWXhPtTCU
	 8YNzL0imcf4GW0XNva0VB9Zuk7n8SHu071NAOnfAnMad8TMONN5rOSrHlHeKBURq8u1VQ
	 VBb5w4i5PLwG2t7T81SzkBWK2jS6wIxxGmrWRiGynapwMAavK9zbX9D614so6yJlxQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p+yWvabUSghuHm5RLo7r/Z3sOeG4/1XKKJzP9nRWHAo=;
	b=KRJrEhz24VswFUb/fMPk4ar3gQTINjY+LuEJQ8En2JKfDoC8/zDbjw/9jGOXGjiiaSRc
	 YvUWcjQle/GGEBD2X0C0Wy/XvbdDa/n5SyxTciUb2hFxOgMIMvWO8ySsXs/KMZLSYqb0s
	 0fmcq3lR5sQx4b/fO7cWg306aQyb0fSjlJgt+H8d43PHX63hNL3mzZ6lKMhbbewRXqOxs
	 rVtuW0Bgji7uS8HpC//FY8kHZcJxsFabNBDTONZQEpvNFerWVEa65Ytp+8qZs2p/8gEtg
	 0a2yrQJHqt95phAzQOEHWQzZRv8OOc9OavUkUjgyZqpzlqwc2gEb1kHAJSzo8loucYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ixvwz3IH;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB510606A6B1
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 22:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB510606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ixvwz3IH
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so608359b3a.0
        for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 14:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797029362; x=1797634162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p+yWvabUSghuHm5RLo7r/Z3sOeG4/1XKKJzP9nRWHAo=;
        b=ixvwz3IHKiFTI/za+23gzEAbTQkE4SjusRwwQ0xAP6/ZCHyDfbgu6sw0sFVAjqRBYo
         jvoJuj9l3Wo00PTYHeePgC/KOybxA3ht5KhKgfb1YBFacBh3GsbQLIOaPiGl95cW3yqN
         5KoEwJVH6bgOhzNgBeH3X+zyB2LvioduEzn9jX2lFXT0zEJudCy6JVdM2W7jgxtRH5fq
         enh250rFG5mncBXmgJk6zVtDVMP2JPcZsDbQpG4ahkQ/bo6/ZHVHm3MT/n17frSSXCUo
         BycSHOFkNlVfaMI6SqFxpriMcpNDCb/HkM0rTRg5qHqdPVtyZ23NKp1LqULniAoohJtQ
         xaog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797029362; x=1797634162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p+yWvabUSghuHm5RLo7r/Z3sOeG4/1XKKJzP9nRWHAo=;
        b=Je+WVpilLrVWEM8+mmXxKr/n9TMm1RTVp0zANSkJ9A7ZJbBh90g1KLr9bh5wu6Cett
         DRUm9O7QaJ6YT4ycfVYCxTJIN/3wNPHf4g0PjBUwV2EEip7VwUNHf5TgCGOvhd8mbqiZ
         OnJxbafdIY/X6ArXPhTMaN5eV25oO1Oe+CNFAeBIbotPZZLynh6OpA5WVJ5bfykWBpng
         zFl9V9aj0JiTO7BssJpskihmj0uIPJsJ0E8FowAtU3PKOqoaPjIrLHJaAIjP0NlrPpC4
         7frca+C4QPzketdKigbFaRNLOmuDM/CbvGPB+I6Vz4JrhV0VwmIvaj+f5ig7ONZRqQh5
         Vqdw==
X-Gm-Message-State: AB4q+uGycLg2aRada1Dxr6fieFLQp98QX4tjI4MXKBmgdIkczlBdQSqY
	KDtp1avRWDpIkCc3tYbdrhzskU1E5VZrpkUcrLDgrkXfjkbqkUBXjNwACjL83A==
X-Gm-Gg: AZFdTZfYINTZMED5tvqfixbdamt0LNZv358+pLZLTuSfZWONlcODaOThCs9QfoXVJJq
	EJPpcTmwvl0CB9NQDpvLfFpYbkbusygy2W9RU7f2fCJIHOYZwzAMk4hhW1JyH3KDNUXKbHWvsqX
	9MJZJ9Kcf+HiO8/Y8Uus8oC1Frjj8/LtUHJCqt/AYQ6hOUSOIun+gD29AsN6D+f/cRSgLm/+XCt
	M3X/plENPqU7yfvBvtoUDq2xH+IdnL7EpNvO/FGcGlyRmj5x0xsUbCLQjnqTQ1wQTW9vnjVj6Ed
	CTkl2B73C3NLELu5MZNB3bgmcp9Pel65yazW01FU/45hQPkb/lqoHX5Yz22fuVnRz0pjVKo64Vd
	TZHlTvhtgMBwGJj9R4KGKfBIhKJp1YU2GU9rKLqmE7hWATB0ppDMk4Uf8qODkBaz0KiMu5O4xPn
	CQd7rT8ZaDaflgFeQWfDd6Ac14prjS4aGFyFBs6k2o/arDeZ8fth71/7aw0/+dFctwYBQ8OYtp9
	gm3cqAE+ipoEwxKO1BFPaDeFbWAE0jWPYbzYbB/HkMg+6fYzPvEolc8j5dkBc4LkD0xy9GpLZNK
	yY0SRd5wCheoanHSFFK53YuDNUSoEEzolV+KViejdMRoXWkbUwPhjy0GhQs7ILjk+XQ9U/oF+dV
	dMa2nsEXYyXJ5XjVqlcXL2CmjP2NrSrMNQI0GJ7+tzpMw5ODqNiOz795H6+AQxVCJISbjQm/rbr
	5ycqZhyu4+bgxN4aK7WJG0ipPNMD4qMnIvwj9hN9mscgGWfUg50wOQpwxiPF4=
X-Received: by 2002:a05:6a00:856:b0:89f:1b32:29b3 with SMTP id d2e1a72fcca58-8e98174ebd9mr142411b3a.5.1797029362236;
        Fri, 11 Dec 2026 14:49:22 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f28459efsm2613109b3a.52.2026.12.11.14.49.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:49:21 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH v2 6/7] crypto: amcc - fix the inverted AEAD error ratelimit
Date: Fri, 11 Dec 2026 14:48:58 -0800
Message-ID: <20261211224859.570943-7-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211224859.570943-1-rosenp@gmail.com>
References: <20261211224859.570943-1-rosenp@gmail.com>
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
index c56298ad3a8f..240854e52a07 100644
--- a/drivers/crypto/amcc/crypto4xx_core.c
+++ b/drivers/crypto/amcc/crypto4xx_core.c
@@ -583,18 +583,13 @@ static void crypto4xx_aead_done(struct crypto4xx_device *dev,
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
 
@@ -1345,7 +1340,6 @@ static int crypto4xx_probe(struct platform_device *ofdev)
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


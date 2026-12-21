Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815942;
	b=jeDTUNXedf9tMy6kK7gKW52qfa3NSDQfgJuT29SkGIWqcbJqgeviQXDUjVdHGypI/Gwj
	 I5AW+85bUJSWl20d4QOxx+g3tzJJjZB43qS2snIvFEUa/2tGA8bEgk3JqSJjRC5XlQCmD
	 28L1OVTMXG6x4wWDKSRhTNYYwlM9nltQasqlliEREKtvN3KmHCc7CT1VZhkUOWKGOsmFn
	 Fym28xwqc//cY3hyNn3+ww71TtePiVG+Ci24OPKtN5cpqllWjr70JlKw3pGlkbZlBOmO9
	 B8khSn4qmKo3HiVaDhjw334i2c63DD1ldah9j/93Ox1vnQsexHXdhau6kRhIB6POoWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XTydKGPLJ43U6ZF6Fxx1HxlIb4lXuwfBHJvxGSW2jVQ=;
	b=L9AkPzpKn1mjaFMOHIhUE0uqIHQlKGjr+2/1HNGh0LfkXwG70qKlqvFx0R3h+9YCboUO
	 JKBcRqi4ntN96ezu5e7U/bqfjOfizW13vMBhzBNs6NoovSuKFz40MYHl2aLBbYATYFPlB
	 nhC6hFiGUswUjrtteV0GG4VgZn9Usa47ZVYOjDxpEfqBh2bMroHQ8uUtw/LFEchKYlJuR
	 ZmORyIl6msyCQaZAWaB3Z0uJGX0AKbrgw/vhBKoINhDzUtIn4Xf9JS76wDAMLsoAKJGQa
	 fEdsqkU8OOCrSURtDZbAlLhlBiXpJTq4GsD0X7coql663FO6jJEnIoPonLTCGVzYMRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hHJ1uli6;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF687606A32F
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 01:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF687606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hHJ1uli6
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-95157d59e0cso231264485a.2
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 17:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797815941; x=1798420741; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XTydKGPLJ43U6ZF6Fxx1HxlIb4lXuwfBHJvxGSW2jVQ=;
        b=hHJ1uli675eu7iaz08EwgHPYdzyNtM0Wz0+/wiqYb6vfM5HtgY0WJvUQu0ILiNa9q5
         zxsI9lP8FXkKJHmaORb8LpH8l38BxDwzuk6mZjD85BsOiOad5YPVNB47KdylqRTJNS9k
         +cflQAENs/V3NgztUJ5S27s0OL8P9ueB5r3wDp2bSYTy2xaVGLUtWyA4il2lNO4fuJjY
         quVN7Dzj7NCbuRAVFuRsaZONxeehpO+vevE6nJdeswmGvnnwVP0kF40bNcS76QypgbT4
         1cq9d49qt2THqhogqGJjm2oRrBYqWubzUZe+medp0lo+EPHpbuQZfLwuXxAtE83bhMhg
         xWwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797815941; x=1798420741;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTydKGPLJ43U6ZF6Fxx1HxlIb4lXuwfBHJvxGSW2jVQ=;
        b=etaWlhmsQtUNYGrMkFxPQR3Gu7eCB57WsCI4+ypAmYwlMo9oeshx/H5RYkN/ajlL9N
         nS2NKWTM4faX/nOpt/RT9rzkJIjYlpi2zjwqOApHqiXxPSDqG+8//Pe01n03K6KVWQR8
         qOF59rdbdUIWL/WHBi7qEFmnn4dlJVmuZT446AG9F5ftKudxCTRJ8+an+QHHLbuHdYdq
         fhm+uD8/Q3nmiIM/4kDcXxP4u3UD+oOiPv9g6BuxoVvz79vinVmAH83/Jc9oMNEvePlx
         GXX5snnx9ZBKmJwZJ54wbgp00AqvnSoKQ6a3DooW9D+r+iKkoxTkW77ZfmOBFV5c8NxW
         NNsA==
X-Gm-Message-State: AB4q+uHlKLa9SOSF5om+YGSrDn72tDXMZpeTs/mvANtMJQ+sj0QgJ4QO
	oA2AXFzEcLrF7hh+/pSY/kFsJBxoJ2x40O15GpuWu2MUmwCPAt3ktPig3o5EyA==
X-Gm-Gg: AZFdTZddieA8+pgduf6CeIHbNUc/c+TiwCLcb74G9kDe6Y7ldpmNyxrIFx6FhTGVxOB
	8uH3yNv59xxZQsdnfXMFjRkc5+sPetOg3jtjV4PYfQhf6yYmZxXTr8SC7GTecqEny9jBl4MEaVF
	M77WbmK4YOEJyQxhE0L0TAi73Xi294mpbvT66Ki/Vpyv8nR9YS/F53Evx/q1WNW6hJ7p8do7UyU
	vRNLdtJxT/0/SRypjo+XOtanXXyNkT/ujtAwZ65q9BoecQqaLyB/hQBczbDB2RbyX1gg0MFPJye
	Dm2PP+FIxxArVZ5/MTMQECWtswNRXPFg4GmCwab1cX12tOyGKTW2SzttEuetU/Yc8PJAd4tJXvZ
	0j11S+wxOcQAMGU9g7OkZT9BbmD3dRR/WAuOT7Ep8YUK6kbn6HvDeB7D5nxV4Lairi4Dw0QwPrk
	Xc5b10BO6AjSv2LYj1abrdc6QtqmrdwDA0PWm8VAGW6S0vQNt52Gg4RhJnQUW89vKzLGjo5OfE2
	/d+T5aDxdPdnFr+UyQ+qWGz59/uSUdaJZb9rWavQ3fgFgPto5Aoy/nHJxzuuYnGw7fTxhve85Vb
	iJRK79C/im3Fc4MedYkTLuMWvLbgG+udMtIlN3fw2e8DMhocEySWk+kNPcc1mewfxStUM5HrSEz
	/AtJZMZj9QMpZp0ZF9z0YYgP8dt7Kug==
X-Received: by 2002:a05:620a:2616:b0:949:bed0:b895 with SMTP id af79cd13be357-9520c32379fmr974295985a.72.1797815941023;
        Sun, 20 Dec 2026 17:19:01 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm437126585a.26.2026.12.20.17.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:19:00 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: octeontx2 - Lock engine group teardown in capability discovery
Date: Mon, 21 Dec 2026 01:18:45 +0000
Message-ID: <20261221011846.19515-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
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

otx2_cpt_discover_eng_capabilities() tears down its temporary engine
groups with delete_engine_grps() without holding eng_grps->lock, and
otx2_cpt_dl_custom_egrp_delete() checks is_enabled outside the lock.
devlink egrp_delete and sriov_configure are not serialized, so both
can delete the same discovery group at once. Both pass the is_enabled
check, so disable_eng_grp() and release_engines() run twice, which can
free the microcode DMA buffer twice, decrement eng_ref_cnt[] twice and
return the engines twice.

Take eng_grps->lock around the final delete_engine_grps(). In
egrp_delete, reject the request until the default groups exist, like
egrp_create does, and check that and is_enabled under the lock.

Found by static analysis.

Fixes: fed8f4d5f946 ("crypto: octeontx2 - parameters for custom engine groups")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Not compiled: driver depends on 64BIT and objtool could not be built.

 drivers/crypto/marvell/octeontx2/otx2_cptpf_ucode.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/marvell/octeontx2/otx2_cptpf_ucode.c b/drivers/crypto/marvell/octeontx2/otx2_cptpf_ucode.c
index 465f00e74..6907f6b79 100644
--- a/drivers/crypto/marvell/octeontx2/otx2_cptpf_ucode.c
+++ b/drivers/crypto/marvell/octeontx2/otx2_cptpf_ucode.c
@@ -1591,7 +1591,9 @@ int otx2_cpt_discover_eng_capabilities(struct otx2_cptpf_dev *cptpf)
 lf_cleanup:
 	otx2_cptlf_shutdown(lfs);
 delete_grps:
+	mutex_lock(&cptpf->eng_grps.lock);
 	delete_engine_grps(pdev, &cptpf->eng_grps);
+	mutex_unlock(&cptpf->eng_grps.lock);
 
 	return ret;
 }
@@ -1781,12 +1783,19 @@ int otx2_cpt_dl_custom_egrp_delete(struct otx2_cptpf_dev *cptpf,
 		dev_err(dev, "Invalid engine group %d", egrp);
 		return -EINVAL;
 	}
+	mutex_lock(&eng_grps->lock);
+	if (!eng_grps->is_grps_created) {
+		dev_err(dev, "Not allowed before creating the default groups\n");
+		ret = -EINVAL;
+		goto unlock;
+	}
 	if (!eng_grps->grp[egrp].is_enabled) {
 		dev_err(dev, "Error engine_group%d is not configured", egrp);
-		return -EINVAL;
+		ret = -EINVAL;
+		goto unlock;
 	}
-	mutex_lock(&eng_grps->lock);
 	ret = delete_engine_group(dev, &eng_grps->grp[egrp]);
+unlock:
 	mutex_unlock(&eng_grps->lock);
 
 	return ret;
-- 
2.34.1


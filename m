Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790541;
	b=elYd0OJ/eANf/XBl6YteKC5lJuEU4dqDAKQHpFrWdJoRX/DM8b9oW8jTZQFFQprjiIy0
	 Ve9ACse3Nhawrmo7OnzJESqmjiH2SwV4TwwRtZetwHVzl+qhxjK5CBOuhFP36wDiSvKk1
	 oDKIf3KHJUkh0krw9MLpaIXfCzErQf/sKtiP/Z3ZeuWSfD2wosRNYPShOrSK2kf5ll4mq
	 2bKeXPBVnfjB05FTOJ5EEf7QRZ7cVNF6cWa0kIvXbCM5a2DwyZqUY5h6Iy0ca6ERbCGCr
	 NCw5QBgxsuirG3+weAD4LZm5fqPRAsUUi87EMIAPkYNkt+t8AiatEpDKmD9hK89mEtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kQmm2AFzMYXBWunwBC95oCknMqSNncsBUorg1shWFZc=;
	b=ktJ8Iln17Cy2b14LGpcx3U+YsknHrwjehPujMkIS9vv8f8SHbYDneK3Whqe3K+fKki7B
	 iGSPKzVpDjXAmZp/X4nwhFofkN0Sx4q4YWutSIXpb4WAIIb7FBlrizvOXij+GXUeBa/Z7
	 7BeLFdHyY5KchShnKbT2rdx4Wjxt5ntIopRjW8N4KY/rZiZAHM6vt4VrclmV8baOFxp+v
	 hsCK6yPUf/Brwm/gsjMaibDGM9eGTlqYj1xIr5cVrPz1WDe6IrgF6rfphmXnqdflqZFNZ
	 KJixgUgfNqTnh5Oijq3RrrZUaT7syWwjBWroZjByXpPqL1tkzAvAWJkx/ikmwXdz82w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEE8tpgV;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA65606A31F
	for <linux-crypto@vger.kernel.org>; Fri,  1 Jan 2027 08:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA65606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEE8tpgV
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3be058bbc73so58128041fa.1
        for <linux-crypto@vger.kernel.org>; Fri, 01 Jan 2027 00:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790539; x=1799395339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kQmm2AFzMYXBWunwBC95oCknMqSNncsBUorg1shWFZc=;
        b=fEE8tpgVjlOQAD/2esB3v8loESOx8Ro33XxRC84asd3SMKvt39OQghr29g9+u8ITCj
         czKLJYT8SkoWyEMktcgvBHisGQk9uCwNuUVgOHGix2Mu7jMYdriQXOVpqwT6xLGkBMK2
         71heleT3gFl2lmOw1RtjXw+AjQswl6kP3N4EBTfincLeBTRLZDCgRSJD+PwWjVIU85w6
         lC8GAeHx95FeqBV60Wcb31Lkrz5rSvNicDKouRRJRnF+MfrA1YXLWI/rdvqmUpd11um5
         chCFRs5vN15snp/uZHIvYKAZd7ViHNygJHMFueXIsRVTq2rtt1VlSfo91ilVzujsjkjv
         xp8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790539; x=1799395339;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kQmm2AFzMYXBWunwBC95oCknMqSNncsBUorg1shWFZc=;
        b=1fadYrD1ESVwQOIelQs2qfAAtuaeRZm/fypKPZwLK8AKKvUjIAYb4oC1cG4lgXK2Kv
         UUDSJUgYOixm7+rvbPVgjw07aM8IHSZdwJqpgjEEM8usI2wuUetor8xXD/odye6/M3jQ
         wBu5Ur1EDM/RR/xAs7MEEIkU8K+i14ePSy5Zg+YBJS/qVo6CPRuTXUbTbz8nBsWr0E41
         sw13sVjlHuXZzDuUpBSH66irnr5OMuVdrdFIj1NcTllXOtbKGEIivvlBNwU+3ZZ/U/wF
         sNiZDx/x8Px8JD6plf+Tl/JU2epZk3mX7NbhVqtZie3C/UmG5dfethde0RkiZU1QKIpg
         KVOQ==
X-Forwarded-Encrypted: i=1; AL+hErEex/y/IDSfMRwW+hWuxy0MN+pG3/Ekf0SKJgBWX4lIj3P4MauvjGEWlsp5ataiUT7aYd2+MvZ+plTxQPc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ0EcT7HLmEvyLGTfkWTBdFeh1vPSyngE5KlI71pXNf4RhNHd7
	MXwDNXmN+HHjX1SU1F+gGdjAR1OuE57+iCCJ+y1itYWlMh5X2+qla3Gv
X-Gm-Gg: AZFdTZdXtoapoohHqP6T+q2EAZH0xc95NMIIywaowmO61tyz63AmLvMzuyvQ8Hp1wX5
	v0aPYtUEWQ6jWYI5pUQvkYqzXxXDYCbRhrmmZhHyvWKH1Wfk56EYyeNOP61DLi6qN5qSRWxaeti
	yQ+SbRJGu/vnUQsNBJpZ6/ifIpmvNRhopxz+pTRM24w2JB2q1gcML/R2ifYzN05DJXQtlo+eN2Z
	2TQEtDPZGQCOs9DhwQH3tFw/PqNsVYdXAp7cNhl7HuT+DKIZo1zYxKYtElpts8VxK8eEibNbEZL
	xB7JHzMmUeZUmwkaiBa+BSsVpxhw/RgwP3cpQeM0FU8LukNmsAtWwDahZ2TtFlDqQc/vt4JislU
	A39dKo5Ql3cp5T4HhF6LJsvYtVez+XgPYY0xbRe24dXr/6TEKtwHbES/P8b5JUCc1+HUdJfYzTY
	F+PM/5v7li+XmkhcFoMWQmrHmXX+dbZ8daMNeqKB/wfBl54BYFk4Ea5IgSUL0yla3qLS7NojIWq
	NXMO7K75xFzy2JzLW8tyjy4TJEREMy9+Cphfo80vCORS3gPPzCHmCIn85n5VfPEJliZJnYL1kUd
	pPWdNXX3I22cofSUAcw+5B2nVbXA5MV4z/+XhvZVp3FWGboGuJE=
X-Received: by 2002:a2e:be05:0:b0:3b0:2d2f:19bf with SMTP id 38308e7fff4ca-3c254333274mr67784001fa.21.1798790539083;
        Fri, 01 Jan 2027 00:02:19 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.02.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:02:18 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: davem@davemloft.net,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	maxime.mere@foss.st.com,
	linux-crypto@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] crypto: stm32/hash: finish requests when DMA preparation fails
Date: Fri,  1 Jan 2027 11:45:57 +0400
Message-Id: <20270101074557.520-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

stm32_hash_prepare_request() can fail when allocation of an aligned DMA
scatterlist buffer fails. By then stm32_hash_one_request() has taken a
runtime PM reference. Returning the error directly skips the driver's
unprepare path, so that reference remains held.

The crypto engine also retains cur_req when this callback returns an
error. Since the STM32 hash engine does not enable retry support, later
queued requests cannot be pumped. On preparation failure, clear the
device flags and use the normal finish path. It releases any temporary
scatterlist pages, balances the PM reference, and finalizes the request
once. Leave the current-request assignment after successful preparation.

AI helped review and draft the changes. QEMU/KUnit exercised two queued
requests with an injected DMA buffer allocation failure. No STM32 hash
hardware was tested.

Fixes: 3525fe475245 ("crypto: stm32/hash - add full DMA support for stm32mpx")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/crypto/stm32/stm32-hash.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/stm32/stm32-hash.c b/drivers/crypto/stm32/stm32-hash.c
index e142bfad6643..15ad14afb62c 100644
--- a/drivers/crypto/stm32/stm32-hash.c
+++ b/drivers/crypto/stm32/stm32-hash.c
@@ -1035,8 +1035,11 @@ static int stm32_hash_one_request(struct crypto_engine *engine, void *areq)
 	pm_runtime_get_sync(hdev->dev);
 
 	err = stm32_hash_prepare_request(req);
-	if (err)
-		return err;
+	if (err) {
+		hdev->flags = 0;
+		stm32_hash_finish_req(req, err);
+		return 0;
+	}
 
 	hdev->req = req;
 	hdev->flags = 0;


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626550;
	b=AbNUbj5bdFKPbR23YAjXa02d1p0FHhvLGwT8mWWb5GERfO1lSAs+bONLvMWx2eerP/vJ
	 QBREIEP4ytKUvC2L7rP76wokW2CdhV5BxG0iD4jP+w/51pb//ebm+bt9NYEjVLOvMk8KE
	 TLu+s78//elBdKzpZSqQwsEtgN1KK3QSq5wpl1/Ykg58CGOWH4N8G2qSZ8nT8zZXi7blv
	 hH0ucM1LGfrgpaMKUPyNRpNy0bhOC2uN/oRxSG1g1PYXBkQRsuReYGVpmVE8ePDw+iZrz
	 Pzh55dT9R68blspJw4eF7K52dQ30FC7kNy6KNl5qoHqIh8xjig10tN3ir6SRFZ/AODQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=r6JtLAWpIV0hTQN32i9ZeGbQMcC2XLPaFF4WcoddZx0=;
	b=b24dTc7lwk49toQ7Lj5kYM9XZJGu8Ctyt91NgS/8Ff8Tv4V0uXnjSoiaI+CGa2+9ObS5
	 QH9kCYYeSMXLtuuGwNxEDZNFAGXlJDOiuDdYdmy/x125bXsVaiQLpaql9LaShII4mtxce
	 U/xAxpcjiCiGfhkhF4GAZy1Vlk9R5aF4B+EjtCuGqNFC4h5W/CxuWaP49ypHxIOynFMCE
	 baBq7GaDKioSl47pcMqT2guaSO2ScmpcEjWr8LtwuUQnsITovF2BzMw7TwbmKKzkZ2YXk
	 9eaJi5M4dK+p3riRwpxoQObtbFw+Xgu3ODKL5HrsTPA5UXd/zNNXLs/RHK4ZmvGf97A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owPlTIhp;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D939B606A31D
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 06:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D939B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owPlTIhp
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-385d8a00598so4218614eec.1
        for <linux-crypto@vger.kernel.org>; Sun, 06 Dec 2026 22:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626549; x=1797231349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r6JtLAWpIV0hTQN32i9ZeGbQMcC2XLPaFF4WcoddZx0=;
        b=owPlTIhp1GZ0SjI3hj4bLq+UhJ3Q9g62YZrg9up9pS7jAqok+Bh+WTm+lNwkuqXH2/
         wBIRYBN15QZGn2+Gjs8tEDF926nnPQeaTKVjqloYwQUxWgYg2nWjlHtEZ0YHELxrBDSo
         me/sgGoroxkSICfd2dPpMJ7ci27oUFO44Y0RVliCEhscwmFtE+G2l04JftpMHpVDnqyg
         pEl4ZA49J0LIaQ+VueP2RqJ5BqewHp5Ez+MKburcu84IX06veN5Qv6erkWRVlAXgKo1r
         NwQ270gh91kjTeWU67TNA55wsZi55PsDBnof4KQRXZJLOGsyX1EtBRmESq04AIAFTfDz
         1bQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626549; x=1797231349;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r6JtLAWpIV0hTQN32i9ZeGbQMcC2XLPaFF4WcoddZx0=;
        b=1Y1a/pp+FI64T76uJg0ao2A2qOTYrNLZYzE48IvPn1J1TjReY+rwUmNILpkJmDOkf9
         uIRR83z/DiQh5I0sdJzW96HdzG1z/kc1bayN9BaxF00LokaUTbdAYvR9posVT3oLDC5A
         2eHxNtbUt6VLPDi25RmMjbfGjZPZLQNKWTb4rcNoPmzNebYjCywPDx0mx27mPULGUZwB
         iGvZJFWdnshOIT5IS5qmeGM//MabsLRLEeJ0AOsOoopA/hhTfPSQWA+8nRqfMwM/iLI+
         RjwzZRsWBko/sjLzthCX/P3//0aAMLihr9ofkmUch3v7MXswKz7xMC3r4WNnyuug2EmG
         OozA==
X-Gm-Message-State: AB4q+uH+pX3MFZ02M6z2M+7+RA1ZcD9i8fUAR+DdF2XuFxWmtvrcC6Hp
	cdnsnRQ1AQvYL1FwvEHZQqosI7tWcfqQtUS4ufGZ0156cwUZDGzScY68
X-Gm-Gg: AZFdTZfZ1MWxdzsDcKfjW9ycv4IAU9UZDy1wZpdSAP1KORI5c68wIWjLZK2zHCFLQWV
	94RUMrQklz7Z8IFWFFyzBUrPuhzzgmYv/+KueZu8J2/ODlkPSXCpgM9NMn4l5uk3Z4uf8/M00qu
	8MAsgtxYKidZNG5zBJDAIfOyPQEFWplsM+3IWMz4tLG/m1TT1igMyP+hILmtiaRdGhoh3eG+X06
	i5dwo4UhPPtDcn7J1ahNh5xdZklCVzRyB3GGPwhPI0sC9thm1kBJikjQdvClGSKGYoenhewoLLa
	lmen6y+YSj8OQBhkfRO3R/XRaIQwY9p1/ejqlb/gYsivbtvs9QFqwIkChfWxrcBtUCAI15ujg8A
	iS9YZx8CcB/sSNvAzFqJPw5xq6FDm0wh3hpLyCu0vjx0W6RDoXpRJZxG2G1tM2Mc4w/SOw0P/kZ
	IJA7LkG9o50ljbvkspuGXUINf9MgiM3JZbSNp2MK0aZNpi+85FdMPG1oMSLnkdX9H65uCZU/WyW
	TSe9jIWNB6w3PNX0UdTGBvVMtvm1MlVcFN2GLsnff6CcbaFNg8bIRM3r6Ic20SQGpD/KpLy11EX
	cnXdZgWknMNkCzcOfiWIkyZW93VvMg==
X-Received: by 2002:a05:7300:2690:b0:36c:a44c:1763 with SMTP id 5a478bee46e88-389949ce29fmr3490517eec.32.1796626548879;
        Sun, 06 Dec 2026 22:55:48 -0800 (PST)
Received: from raiz ([45.251.35.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm43345060eec.2.2026.12.06.22.55.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:55:48 -0800 (PST)
From: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
To: herbert@gondor.apana.org.au,
	davem@davemloft.net
Cc: linux-crypto@vger.kernel.org,
	Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: cryptd - fix cryptd_aead_queued() return value
Date: Mon,  7 Dec 2026 12:25:40 +0530
Message-ID: <20261207065540.16376-1-raizudeen.kerneldev@gmail.com>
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

cryptd_aead_queued() subtracts 1 from the refcount to account for the
caller's reference. If the refcount is zero, this causes an underflow
and the function incorrectly returns true.

Fix this by removing subtraction and checking whether the refcount is
greater than 1. This make sure the function returns the correct result,
even when the refcount is zero.

Fixes: 81760ea6a95a ("crypto: cryptd - Add helpers to check whether a tfm is queued")
Cc: stable@vger.kernel.org
Signed-off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
---
 crypto/cryptd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/crypto/cryptd.c b/crypto/cryptd.c
index d8dbf07ab426..fe03376916ac 100644
--- a/crypto/cryptd.c
+++ b/crypto/cryptd.c
@@ -974,7 +974,7 @@ bool cryptd_aead_queued(struct cryptd_aead *tfm)
 {
 	struct cryptd_aead_ctx *ctx = crypto_aead_ctx(&tfm->base);
 
-	return refcount_read(&ctx->refcnt) - 1;
+	return refcount_read(&ctx->refcnt) > 1;
 }
 EXPORT_SYMBOL_GPL(cryptd_aead_queued);
 
-- 
2.53.0


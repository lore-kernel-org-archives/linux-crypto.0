Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317158;
	b=32aAqD2Am9T4fmCzHXiY61/Sz8WWgc5ONpdb3nDkZ2/1OE6wNpS1Wjop64FFrSrvAh0M
	 TniDUmvBxdcukedm/+HpjETlEmrwgpfJrPWORwtwbZ2w3TVtmiHNgQuQPH3n5Y+apH38C
	 NfKbLwffowamh+2/p5prx/MSy98cg+vnsncX9YKm/pbsiXHU5i9JaVhKDO0OoUrkSgR4R
	 23TbXIPhZKRrbr4+g5UBK+SXQV6WBG0t0n5AIsqYBQaCUTD8FzOir2G6UIokyrJZVAQkh
	 FfkLioSJeXGYwpcQOpoP3RBAsbXHD/qhJJtRcwU6HLe59pZf1+yCZ4p2gh6zCN92U7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lvONsiuw2P+ecyMSCxZgw8QwiLKursv/nogc8UjnHzE=;
	b=3AecbAWzQMw77r1Ru+3fOt7gmQRDoypPT/ZeT8zlYTTKeSRaDE5ocB9/li/Fpi/SU6kM
	 Nl+WhjQQn99vLQUsqbq/3nygtkUXmXDMqCet2GDyRdvhrmtxsfeS9XGhnt3QRT2+vXVPZ
	 CQ+77wJC9j271BEuAolLXedFicALqpzJ77mdgLM0f60ORRDQgSIE8Sb82Cv+o7b0n6Fri
	 +lFShK6/aL5EqDM90pYhYAYnS1tvY1SLUpc+AYyCLxtfR90R5E4UrncI1roHBD+bbHOBT
	 Q+dGgt2kEkja+vJf/4ijBvx0jt0pGUjaG3/3lIcW8Ly8kgwjf30R+00JWxkKCMjv1kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hlfcai0s;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68666606A33C
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 06:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68666606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hlfcai0s
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so168874a12.3
        for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 22:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797317157; x=1797921957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lvONsiuw2P+ecyMSCxZgw8QwiLKursv/nogc8UjnHzE=;
        b=Hlfcai0sQO+6gKc7ObivPg2vm2Ek2Wi+uBvsswyDtMeIGhiWZ3cE3Usbr5DzIaueJt
         iGpwBbS5R6/I6U/8PK7D/g5HQ2OS6C2/fG5trWWHBu3JPqyoOqy/NkIYnKTP4ESKXOAd
         edybs9FpWUqlOFeI2dLwgngcTQ37e5nJgddxq2h6/4cnWr2ZrvWL8bMOxDfqHeqpCStB
         fNS27Rc4AbDgaZVjmu0wrVLYcGt5w+9OIZkcjBc3+s9ieRJgYeqsKCc7m/G/kmxhWyjt
         k9PIgeZ6Zqu8dFGGPXv2+iagwaoG6HccUGLaUP3gXNClnK6vqwmdcPtrmH5zZ7/CxU6N
         3cZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797317157; x=1797921957;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lvONsiuw2P+ecyMSCxZgw8QwiLKursv/nogc8UjnHzE=;
        b=r8nDGQcek0U7mdLrT1yf/NuCoC5lDghbll5JVsox7RcAC6XZvCyngdt7W87FoAXRTl
         W9Y3KUdFPZX8WkrBuw1zsFFVNEqc2FmdGYj6ogkEylWhNO+9qD53sn01Qazk6hUJLetF
         qOIDuN54yfghywEf5wwxIrmKhNExSI9XqzxY4G9IjES3W0C2ENJ1vanTBHwYjNl9K4BM
         cudiCuaE698wP71i3alGi32HBeTExynkMDjrFY6XgMQdh2Ur6x/wvVNPRz6Q1neXSvwu
         qqrxIKBJ4wDSrbw0YkwOFwyVMQj/nhPv1fd3BfnbsJjdjqw4uXhCLZOKRA4zbs++Hz8t
         UFnw==
X-Forwarded-Encrypted: i=1; AL+hErHJcVzxD06NUmF0fS9AH9CaBtiHmgN953R5K0qqgcCZ7wS44Pj3CEtPtp2wWWOA07wrjcW/cgHynEwcgv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDdN07BtyYjbQevBsbkVHSqC6F1bUmccnQMcFLzDWvqyCSDN5r
	WtIFBbjUQ01qhWu2cX+cufzExDh5mcgmEyfyb1QBwyiyaYlbqvfdkDp/
X-Gm-Gg: AZFdTZdipM5v8ha3Pu/miPKpNoxGiZveSHUBAsWMIYvBwn+S3LyUfw40bY+0Swx8uci
	xLz9Au/7WNfQC64caDLpE/uxqNHUD/fXPiHGcjf4WCA6dDADPrNDpGbuqlcmRIhU/+7iRSgJX7r
	XjJo2cFruvUMZ53zUAYpTZnP7zo0Eq3Ch0o5/ORtxSnDPJWGlH5hvJ3N3sfS8bUD1F7r5+Bq7kV
	+Cwk2EdBfy88qn89Wgk9Ux9t0hYxYhAz2INGP5HHtX/Oi5w5Amd64DqmM1/pQ91YHIjvnB+tzIq
	+0VYIhuiE4Sl4jbSIWnn9SJkIiqmkO5xnpTaK3sP9TnYwXZTxgLOMvjIMWoOhv+MwBpN8x00K1O
	DSpZkG22DllL+HgGmNEuKIXSfF+jpdNXBWRmvaEhi09R6kOno5vvAQyL94+nCOMFEsDBtFH0Jnv
	Wqy7C3x4vFYRzmLIAz0qlV2L358WDpeU8ri0ayUZKWhWsJx+d6X4h/UGj16IISqRCwRXs7De749
	T0mlvGhiqHR+jvOfaDUP0JVmZa3A4YIknhvN7raq2Sp2nEWHWHjr9OBVJsxTlYfsMwtLuzzMq3Y
	+J819yDXuOKWWgxwj9TtTVTes8Y+ag==
X-Received: by 2002:a17:90b:3905:b0:3b8:7f1d:81ca with SMTP id 98e67ed59e1d1-3b9313e7547mr1438529a91.52.1797317157167;
        Mon, 14 Dec 2026 22:45:57 -0800 (PST)
Received: from raiz ([45.251.35.28])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm1893099a91.16.2026.12.14.22.45.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:45:56 -0800 (PST)
From: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
To: terrelln@fb.com,
	dsterba@suse.com
Cc: herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
Subject: [PATCH 1/2] crypto: zstd - call zstd_end_stream() until it returns zero
Date: Tue, 15 Dec 2026 12:15:44 +0530
Message-ID: <20261215064546.17004-1-raizudeen.kerneldev@gmail.com>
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

zstd_end_stream() returns the number of bytes still waiting inside the
library, so it must be called until it returns zero.

The driver called it only once and just checked for errors. When the
last bytes of the frame did not fit into the current dst chunk, they
were never written out, but the request still returned success with an
incomplete frame.

Fix this by calling zstd_end_stream() in a loop like take a new dst
chunk when the current one is full and return -ENOSPC if dst runs out.

Fixes: f5ad93ffb5411 ("crypto: zstd - convert to acomp")
Signed-off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
---
 crypto/zstd.c | 35 ++++++++++++++++++++++++++++++++---
 1 file changed, 32 insertions(+), 3 deletions(-)

diff --git a/crypto/zstd.c b/crypto/zstd.c
index 76bdaca32733..af011de06273 100644
--- a/crypto/zstd.c
+++ b/crypto/zstd.c
@@ -179,10 +179,39 @@ static int zstd_compress(struct acomp_req *req)
 
 	pos = outbuf.pos;
 	num_bytes = zstd_end_stream(ctx->cctx, &outbuf);
-	if (ZSTD_isError(num_bytes))
+	if (ZSTD_isError(num_bytes)) {
 		ret = -EIO;
-	else
-		total_out += (outbuf.pos - pos);
+		goto out;
+	}
+
+	total_out += (outbuf.pos - pos);
+
+	/*
+	 * zstd_end_stream() must be called until it returns zero: a positive
+	 * return means that the rest of the frame is still buffered inside
+	 * the library.
+	 */
+	while (num_bytes) {
+		dcur = acomp_walk_next_dst(&walk);
+		if (!dcur) {
+			ret = -ENOSPC;
+			goto out;
+		}
+
+		outbuf.pos = 0;
+		outbuf.dst = (u8 *)walk.dst.virt.addr;
+		outbuf.size = dcur;
+
+		num_bytes = zstd_end_stream(ctx->cctx, &outbuf);
+		if (ZSTD_isError(num_bytes)) {
+			ret = -EIO;
+			goto out;
+		}
+
+		total_out += outbuf.pos;
+		acomp_walk_done_dst(&walk, outbuf.pos);
+	}
+
 
 out:
 	if (ret)
-- 
2.53.0


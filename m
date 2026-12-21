Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843202;
	b=CxbkuUtjAB1BaIlkhZ4m4Ld7kFPIUk0cmtJvHJz9rTaIYf+TavOBahW4dcSEJHSFLqg2
	 7TUvcoA9Vbw6SvqLO7+YLOUVCOI4xKzAfxF5tSdduKMcEMAP5p9MElc1y7WouLQUFLrbm
	 25vY4uzHYTHiK9Q8wFA9+0vEmBPKQ9PNR3rD9WRX9nvtcb3lhydojOdgADgvfBgXrqY09
	 /T/Nvh7Uo251PEbKydKi/3YLf1GCWSJRaa0LscYCF6NApzTzZ5nKAM6PzXmxefg8qAVOG
	 jyb+bt/zS/A73i0teCOrt9SZitt0R4dAJt3EKnZ36xJThjGyc9plBX2uD3QNKeauUNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KRVnvMtMYyQTVajn3AL1PaMhpDDv1ikn1W0nB78nIOo=;
	b=PWIRl2rbPenPEOzhpGX6o55RZzR2iCPbNCJzTqNUzgiHHyoqehRGcgaOdVvmiLxYG8O6
	 ngjvVBVSA+o4r1sXPRXkoaNdpb08kthP229v3WtCd5j1g/TeFsY/cTg04E7m7v5/Rdtjz
	 T9olRYm/24JuQpKlpGeo+hx9moZG+Mwu1HXTNSOimco+fMAOChmGwen3JA6BLwqVIiNV6
	 jwStd+jK/+BcNZ3MfJEP8jacdUyXr0X0imFkAcOnRHI9JXxoIlX9XB8cdUvRFdU2piwwA
	 Su9Ea4U892bRFM6aFGh9i55NLgRpLunQv60FN2bLs1VU8KbVeNrb0Yv+F0tTqOEDswQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TvPqDTxh;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA71606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 08:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AA71606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TvPqDTxh
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ffcf160dso3057699c88.1
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 00:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843201; x=1798448001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KRVnvMtMYyQTVajn3AL1PaMhpDDv1ikn1W0nB78nIOo=;
        b=TvPqDTxh4pW/fywszdINhtp9s4uTSyZNqhAsD6Fl+sqYgdOnwwS+2xpvcfJd4iPcfM
         f0OF65w6Q3VMW/DdQqNp7h4dFc2p59GFSDo+d/GCF3ie66gsQwZO0w7TW7mzsbl4e6BV
         YBglejrMJ22K2QcfNXqRL9AcbucMfufrVUs7NawgRLQ8MgATPMA9/6WVB1Gcu7JHA58J
         gad/LSuy2j4LKwcu6h21u5z+hhrPS/i6BHjh5q6t2q5/3e99OW3/Y2qPJW3sDI0KB7/u
         kykJW+nwHMfu3qnVHH+/TwTQr7jQZbfLRnvOG1rBXpetFK4BWaOyOreB9KZkHdLf3qR+
         x31A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843201; x=1798448001;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KRVnvMtMYyQTVajn3AL1PaMhpDDv1ikn1W0nB78nIOo=;
        b=b7jsWnDgwRMqF1P7ljc9h2pIeJQn1NQzeVpEfQl4lRJgWAJ6EbCdYo36N/j3in5GUB
         H0icIniwPcKDYqBVe7U0Orp1UhkO/F4IP0u0WdwLka8MJrQS3jwmIzwwRlQMi2H7lo23
         daMOaq00MOSVp+DSz32VEtwhAFGuteGcoHZKuhRjxZKS0D8Y9j/5fm5wxNjWtOnU6Vd/
         rMbtnS7+lMbn/zRdqGaeiKC3fHkcGMuxinTOPN7C6eDI9BE2JwHaWBWsSHW1OZFEq/Pm
         TawpJnTff0u6ksl4omnVOLj+YqhWdDuOYXCXv2G2hP/k3+CfGhIEh7+WcTaTfARZMAfi
         k9Qg==
X-Forwarded-Encrypted: i=1; AL+hErFaDnsYI3yavqBHONoWpYGPJEtRb/t9DKde+VKOHoO9E8yr26umMOD6TTdvp0JEK2IR+vkzhDYoCXHPNko=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyt+9pFuGczkVZLUJQ8jHBzXmiBmhmtgTrauoiLL+M3bu+cMEc
	v1oGgfbZmWBdwNjwlXcaQjYJwH8LKSFq17GbxozGZesLIxhzwTVcb8Rh
X-Gm-Gg: AZFdTZdckKJm+M55LLTS5XRHzrzb5m07LjkqPAp6YOwKMoCoPrN73v16SJgBEnYSsuU
	kZHRpK0jMRAGXKuWr9x88APPlCNLaDbU2104cUCqOFCjOAFft/6OD2w+5IqfIRE9rZdaYBM4J9N
	+gy8dQ1d9UvyfnugTtVwR+8jH8D4tEMd8gi6kVBIUAB76m6HIUTT0naXtq9lK6kbAyfBUln+DD0
	BtHo3wypf1Jot2QjA+VTJfrzPtX5ohkxae/6gcwdUsXAK0yBJYjZD4BHBrjGm9kaC3hkMovukyF
	LlvFjncftXuGX7bQwMEAvCYDyiV3HKP1Ith2YkZ36qzn79mQ28F2mUI6VaCsL0ht9A2jTespHg+
	iAJUlnCl2g298r7D951uTclQmTvdpFAC0mbrUELfsuBr3L51ieO9ZyfwJxsvSeHgtaroJd90bU9
	aE0yIhIS/kJgamStvi/XxvL0FEHIUICR28p/sx++N+ZcMThEgMUMuJbJ29HwP5s+pN0wi/KqFsJ
	44u7LC2fXHE/XqdMNBwW1t1UUXzi+2nbnJ2uM2mw07A9wF8/aTKBLcIj+HQQ1fWir5ZvSs0e4SP
	+4t4fyluKGQvTKW7uVUaUTxpZPO2LxL2Z6DR29nJvA9euOsaIEfnQw==
X-Received: by 2002:a05:7022:28d:10b0:1b7:7b8d:ad4e with SMTP id a92af1059eb24-1c14fe09f51mr6231294c88.15.1797843201241;
        Mon, 21 Dec 2026 00:53:21 -0800 (PST)
Received: from raiz ([103.219.206.67])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm26818040c88.11.2026.12.21.00.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:53:20 -0800 (PST)
From: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
To: herbert@gondor.apana.org.au,
	terrelln@fb.com,
	dsterba@suse.com
Cc: davem@davemloft.net,
	wujianyue000@gmail.com,
	suman.kumar.chakraborty@intel.com,
	linux-crypto@vger.kernel.org,
	Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
Subject: [PATCH v2 1/3] crypto: zstd - call zstd_end_stream() until it returns zero
Date: Mon, 21 Dec 2026 14:23:03 +0530
Message-ID: <20261221085306.17907-2-raizudeen.kerneldev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221085306.17907-1-raizudeen.kerneldev@gmail.com>
References: <20261221085306.17907-1-raizudeen.kerneldev@gmail.com>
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

zstd_end_stream() returns the number of bytes that are still buffered
inside the compressor. A positive return value means the stream is not
fully flushed yet, not that it failed.

Call it in a loop, take the return value as the number of bytes still
pending and call it again until it returns zero.

Onlt the streaming path can be affected. The in-tree users such as zram
and testmgr only use the one-shot path, so their behavior doesn't
change.

Fixes: f5ad93ffb5411 ("crypto: zstd - convert to acomp")
Signed-off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
---
 crypto/zstd.c | 35 ++++++++++++++++++++++++++++++++---
 1 file changed, 32 insertions(+), 3 deletions(-)

diff --git a/crypto/zstd.c b/crypto/zstd.c
index 76bdaca32733..d4e64dea4cc8 100644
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
+			acomp_walk_done_dst(&walk, 0);
+			ret = -EIO;
+			goto out;
+		}
+
+		total_out += outbuf.pos;
+		acomp_walk_done_dst(&walk, outbuf.pos);
+	}
 
 out:
 	if (ret)
-- 
2.53.0


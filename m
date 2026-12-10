Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865584;
	b=RYWUSMGSJiBrWKQFkyrXK1HzRBF2G2Jgr5S0n7f1sQcMJKMZRbx6GaOPrqvWiClDI2k7
	 nlCBQ0GRjCXpYHnaOUPDUW1ePOytZ0y3umO2PkBoLX7fFmZrp+u7h9YRmCX5+EQ3E3eTt
	 CJ7PXd7uMoPtUO6ArbVPulomnfnPdHJ3hlVhhoHT4qoEhA/i60vja/pS1rC9rTttUFuZM
	 FUskHKfZ9C2yGKeUureDRJV4y0iI9CmzD29St+qZVyechXDN5/h7gKQOuGfqpeY9k6oPV
	 tkcyQ+aKSgeBbl/GTEu2ArBUyNQoOm9I/w9WYvIDkC61keXZ451Lw9IxpeK/rwCLtzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ai7PdcDio1XoEr+L3grePwWxkQUi8YvwCEZsNA3iwEY=;
	b=4RO8Emaf+yS99A0qgqjGhmsHkMShQOycLhpHzQwgfxZgpE8qFg+xtrwp2Z1mBlpCl2Ml
	 g5pGLzjYPMVBz5KRdYXXVjGIdON15trX4Dre/pkMSYXB9dAxsMIIOQLSpHOCZt4V6yAqa
	 FkAk6fb1mu0zH0VnkaKV9PDiFCzf71ioQVlQOBeq5i7A7a1180JubvED6/euRVkGB7MsJ
	 ZBBPU/qZQTYjR37Sfs65DXSYEq6atvrmr0HJzdUmIWHv/QXDhIqCqim7MAmhKqovr1dUM
	 ap6mDzDnrjxCre4bH2jzc1EcOYindjtLPv0Vbslx3dz9HDlygl+FlyGUBqB88k6nemA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XxUI0/+d";
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59062606A31A
	for <linux-crypto@vger.kernel.org>; Thu, 10 Dec 2026 01:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59062606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XxUI0/+d
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e12426e874so172705b3a.3
        for <linux-crypto@vger.kernel.org>; Wed, 09 Dec 2026 17:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796865584; x=1797470384; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ai7PdcDio1XoEr+L3grePwWxkQUi8YvwCEZsNA3iwEY=;
        b=XxUI0/+d7D+w61iztiD5hW3DC1EWj7DE7ZvFimlnTx1IrYkBo3sngiXcf6bgj2Dsm7
         B5cJZpEhhLNE8JjyRNe8GOmu6uHtGUvwzvMlw20YZ6yHTZsagmAb3tK39ZPPANsxXFL7
         PWSmbkAu5WL7D9PGfp7AZvLKNTmW7MPQwmdL6gJcepS5AJ2K/EniCvDKwq8fIA8iX7/c
         2VT+XKTx9spnXeRO4tYEv6KxCp7tw/7k7uzEKJeY2xzOXQk0XuCyevcV2xP3pnFORYVD
         6yZGiTbqujUDUfpt8xls0W2nQdGmhZOKi6MekZtjK/+BndrDPUfaFfrQfCQi5/143y2w
         QPOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796865584; x=1797470384;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ai7PdcDio1XoEr+L3grePwWxkQUi8YvwCEZsNA3iwEY=;
        b=s0ZO5fbFdTtCKe9OBVjvYibTaUYM53hv/MDy8HNQkq1HDT9n6UIeYErlA3hyh4k8j4
         CIbpdHB4okjyWgdYGYciGqU7EgB0p02DBX/CRcALjrBtpEpXTTJIRH8OBBVnUPnrEq+o
         ry6TDMroS7VGSfxe+h221c2gipmQDBhSbz3/IVzCzlbzSnGSynf0J09EzJEXnH4f+nuL
         tFaKIzdpAHcxlXTw9kQ5XfGNteZpNz+0WyKCcnyocxRZtSUQqzv0OQOPt6CPO44ie3jj
         pzIG+IRobWQQKo9StPn+N5PBh7mRuRkNmRq9ktjujl+07ZG2Sv88WsgrXsoEPi/d4pj2
         TaFw==
X-Gm-Message-State: AB4q+uHFs1eOEsSyul+9pFlKSqXSIF5UQmBl+nPUkVF6A45uajt0pB5v
	bECuthmrOIt30YajIJ/daLJkbUR+DTwUZHo1srbOftDT9JIA01RiIC7sK++Okj28/Lw=
X-Gm-Gg: AZFdTZfLRR4LohWQOlHWZhY52q2qXp8L+SIyu8LW3I6I1E0TCSRVVJucHiFGBxZoZBF
	9XRGxsZ+DBP2OgvD+ieJO2anEt+U0qvJ1sujfopXB9kOWNRZBFyHtaGpVv2DIy/Dn+Lm9K7yEtp
	FkzWNXPdP192i0Q05jbbTys4jzUdcjQ/bK7fLP1XpQ9q8d47tmAYRL073TrvOH8NfOkfi7VJhtS
	ZVwTSfz9O21lt92oCRnQijHyWXIGxssq/LgvoyCvI4+bGiMNuStMWvqrpxZ+9KLGUddtgT+pa6d
	cdCggRHLoY0acvKbXqV30pTPgxWDy7U3V0wMx8rpQjxfkNiWvCSq9Py/wFU3CTGTkPjzU3vMekm
	sloQgMMSfOpmAWBy1z7JrdmSxarGwalpEOfkkF8aWUic4MeXyKFs2rayaKR0yJxQ99LESOgH9Nx
	iGPAMPBr97G/YD2nGgsy8MnbaY85Lv/FC5rtgJhSXrOwfDRekTJjkWUrKLr40tcF/T90WHEtzDR
	o2e+ZW/EhZL64z3Bs8uESvSojjX9GIFH5YYePH5wr3g6Jne63q7v5ZXq1RS6nEFXUhiATJTh5cx
	wuDEUh/+stE5IaGz5QYV5kWTZGbqVnZ/shdgBNCy44OX+S8n3aoGTXgf25f2iBJQEBwwZGOMyX6
	9V07Ws5BdmCzkqDaZ8xNABIx+6ETk0PJ8iRQ=
X-Received: by 2002:a05:6a00:94d3:b0:8e2:a1bd:5cdd with SMTP id d2e1a72fcca58-8e5a95f74acmr4410371b3a.2.1796865583567;
        Wed, 09 Dec 2026 17:19:43 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fcb54a48sm2697492b3a.53.2026.12.09.17.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:19:42 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org
Subject: [PATCH] crypto: geniv - copy the IV to dst for out-of-place decryption
Date: Thu, 10 Dec 2026 10:19:30 +0900
Message-ID: <20261210011930.3397-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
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

seqiv_aead_decrypt() and echainiv_decrypt() pass the IV to the child
AEAD as part of the associated data, so the child never writes
dst[assoclen, assoclen + ivsize). For an out-of-place request nothing
else writes these bytes either, although they are part of the output.

Since commit a664bf3d603d ("crypto: algif_aead - Revert to operating
out-of-place") algif_aead decrypts out of place and copies only the
associated data to dst, and recvmsg() returns the unwritten IV slot to
user space. When the result is received with splice(), dst is a page
allocated by copy_splice_read() without __GFP_ZERO, so each request
returns ivsize bytes of the page's previous contents. With
init_on_alloc=1 these bytes are zero.

Copy the IV to dst for out-of-place requests.

Before v7.3 any user can bind these templates through AF_ALG. Since
then they can only be bound with crypto.af_alg_restrict=0.

The problem was found, and this change and its tests were prepared,
with the help of an AI coding assistant (Claude).

Fixes: a664bf3d603d ("crypto: algif_aead - Revert to operating out-of-place")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
Could you please take a look at this patch? When AF_ALG decrypts
through seqiv or echainiv, the bytes at the IV position of the output
are never written, and with splice() they carry the old contents of a
newly allocated page. The patch makes both templates copy the IV to
the destination for out-of-place requests. It applies to current
mainline and to cryptodev-2.6.

Tested in QEMU on x86_64 with v6.18.67 as an unprivileged user, and
with mainline b83b037f934e as root with crypto.af_alg_restrict=0.
Without this patch, decrypting through
echainiv(authenc(hmac(sha256),cbc(aes))) and seqiv(rfc4106(gcm(aes)))
and receiving the result with splice() returned old page contents in
the IV slot in nearly every round. With it the slot held the IV in
every round. Other stable series were not tested. A reproducer is
available.

 crypto/echainiv.c | 7 +++++++
 crypto/seqiv.c    | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/crypto/echainiv.c b/crypto/echainiv.c
index e0a2d3209938..a7b8da71e342 100644
--- a/crypto/echainiv.c
+++ b/crypto/echainiv.c
@@ -93,6 +93,13 @@ static int echainiv_decrypt(struct aead_request *req)
 	aead_request_set_ad(subreq, req->assoclen + ivsize);
 
 	scatterwalk_map_and_copy(req->iv, req->src, req->assoclen, ivsize, 0);
+	/*
+	 * The child treats the IV as associated data and does not write it
+	 * to dst, but it is part of our output.
+	 */
+	if (req->src != req->dst)
+		scatterwalk_map_and_copy(req->iv, req->dst, req->assoclen,
+					 ivsize, 1);
 
 	return crypto_aead_decrypt(subreq);
 }
diff --git a/crypto/seqiv.c b/crypto/seqiv.c
index 678bb4145d78..9ace1c0b1d93 100644
--- a/crypto/seqiv.c
+++ b/crypto/seqiv.c
@@ -119,6 +119,13 @@ static int seqiv_aead_decrypt(struct aead_request *req)
 	aead_request_set_ad(subreq, req->assoclen + ivsize);
 
 	scatterwalk_map_and_copy(req->iv, req->src, req->assoclen, ivsize, 0);
+	/*
+	 * The child treats the IV as associated data and does not write it
+	 * to dst, but it is part of our output.
+	 */
+	if (req->src != req->dst)
+		scatterwalk_map_and_copy(req->iv, req->dst, req->assoclen,
+					 ivsize, 1);
 
 	return crypto_aead_decrypt(subreq);
 }
-- 
2.52.0.windows.1


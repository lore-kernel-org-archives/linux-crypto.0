Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675445;
	b=OLMUchfF9e8Xwv2GWw8GfLYFZL/sr2T88WUUoehvnbVaUzqj0BvrTDBQkCWMPacFJSv2
	 k5It6Abp6f8ZRdcnFC4TD93xovBxsQkZx024FemBc6ek4IdgrCAkWGYXQVFO00If/aJ6X
	 XoTG1VdYoOO6Wtc5Mu7coIBcelLuaqQw/fD/59nmdWW1sJuIL8/JEzo+8/BToDcpMh49Y
	 XQJe3PUZ2D9FBJdB94GKNweQgWT4VWeCvPpLYPsG45Bn8xswF1FL1hVQw50t5PQpwuBTS
	 3syq9pgaRFmtOP2PJAXB0/a4i21yufleKuG/VCwhZSZpsn+CV4saVUIcRTIoQhMV3cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675445;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-type:Content-Transfer-Encoding:
	 X-Scanned-By;
	bh=LDV8U8X5dXhUYN/HMITtZ8K4qDIajG7HhfEBzpPOHqo=;
	b=ceKiI+nYUp5zxi3rIpPos3+23JosALYisODPc2JCEaLWYVjyC4NyJyeUg930NtGeBzfX
	 BYGSxOrZo259YMw8TyizkmmTlp+iQ/XfGBk8QUU3ScidYmAg1a246eN1NUAThifGHGNdJ
	 aDFHNVR3Nsp5ZGYqFqrfIzaikqVW2Arj4BT8HPGUdkQ7aLFQxIjk5dWMZVXM8CW8n930j
	 TVXcwuXIIPvvNwDak3jNWpGP4YQLztJTfV7KkLSp964kHFeqKhP1Dgu1fRnqZxhGm4sBt
	 rAJTFhRq38A3kBhYwskq2Rf4HBMoU7yKHXShgZCZj0YjaSDfVSlqUy8nH7Hrk1wB3Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MQFCDkxU;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45FC606A31C
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 20:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C45FC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MQFCDkxU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796675444;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=LDV8U8X5dXhUYN/HMITtZ8K4qDIajG7HhfEBzpPOHqo=;
	b=MQFCDkxUQqH8luvRrz9J/WOzWJi8F3hHo3W0fSGalx6xtXUOfwUjx20LjPKYAgXMzdu/LN
	Vhi8IxZ5Ek0ytCvhRh2uF+L3pNYyhPtKKEUV1TL9mkxxXxs/Op4S6YPQ8SFG26EwFEn4nu
	RJ0/tyg+O8zxw9i7Fyyinfs+foWy7Jc=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-386-564MVWRYNBCFFYA4P0xUXg-1; Mon,
 7 Dec 2026 20:30:39 +0000
X-MC-Unique: 564MVWRYNBCFFYA4P0xUXg-1
X-Mimecast-MFC-AGG-ID: 564MVWRYNBCFFYA4P0xUXg_1796675438
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9B53B18089B6;
	Mon,  7 Dec 2026 20:30:36 +0000 (UTC)
Received: from rules.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 4A78D1806D29;
	Mon,  7 Dec 2026 20:30:33 +0000 (UTC)
From: Vladislav Dronov <vdronov@redhat.com>
To: Lukas Wunner <lukas@wunner.de>,
	Ignat Korchagin <ignat@linux.win>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>
Cc: "David S . Miller" <davem@davemloft.net>,
	Vladislav Dronov <vdronov@redhat.com>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] crypto: rsa-pkcs1pad.c - reject undersized keys when encrypting and decrypting
Date: Mon,  7 Dec 2026 21:30:16 +0100
Message-ID: <20261207203016.49801-1-vdronov@redhat.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

PKCS#1 v1.5 requires an encoded message of at least 11 bytes. The encrypting
and decrypting functions do not reject smaller RSA modulus sizes. Implement
the same fix as in 364e520095b2 ("crypto: rsassa-pkcs1 - reject undersized
keys when verifying") and 4cf50332b538 ("crypto: rsassa-pkcs1 - reject
undersized keys when signing") for pkcs1pad_encrypt() and pkcs1pad_decrypt()
functions in crypto/rsa-pkcs1pad.c.

Given the code in these functions is same or very similar to one in
rsassa_pkcs1_sign() and rsassa_pkcs1_verify(), an integer underflows can lead
to write OOB or 1 byte OOB read.

While used less frequently, the pkcs1pad_encrypt() and pkcs1pad_decrypt()
functions still can be called by the asymmetric keys subsystem ("keyctl
pkey_encrypt / pkey_decrypt" with "enc=pkcs1").

Fixes: 3d5b1ecdea6f ("crypto: rsa - RSA padding algorithm")
Signed-off-by: Vladislav Dronov <vdronov@redhat.com>
---
 crypto/rsa-pkcs1pad.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/crypto/rsa-pkcs1pad.c b/crypto/rsa-pkcs1pad.c
index 50bdb18e7b48..abfc2f23a093 100644
--- a/crypto/rsa-pkcs1pad.c
+++ b/crypto/rsa-pkcs1pad.c
@@ -132,7 +132,7 @@ static int pkcs1pad_encrypt(struct akcipher_request *req)
 	int err;
 	unsigned int i, ps_end;
 
-	if (!ctx->key_size)
+	if (ctx->key_size < 11)
 		return -EINVAL;
 
 	if (req->src_len > ctx->key_size - 11)
@@ -246,7 +246,7 @@ static int pkcs1pad_decrypt(struct akcipher_request *req)
 	struct pkcs1pad_request *req_ctx = akcipher_request_ctx(req);
 	int err;
 
-	if (!ctx->key_size || req->src_len != ctx->key_size)
+	if (ctx->key_size < 11 || req->src_len != ctx->key_size)
 		return -EINVAL;
 
 	req_ctx->out_buf = kmalloc(ctx->key_size, GFP_KERNEL);
-- 
2.56.1


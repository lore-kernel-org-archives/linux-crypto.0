Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351203;
	b=F4L5c+O7OCx7Yq6+fM1fsYT43KcfCVZ554nHgZ2THbM/4i7cjBY/+W11oKwzzatd7WBt
	 WKEB7CQV/CPpgVxKKTMGDwlOiKoDC8OLhhPsTew3xjJq1+8nlUbquqaQdZdVl2Y+JDoSq
	 bN1fvb8Q66d/Kwu3KSZkPjwqbkJ//dglR++fycrPyk8J9Z7r1J/iZz5QXLfVmMpwBfkxf
	 bhYZ4BxVpxYveVfFnNJiskVEiU2X77awIVr0HKiOrJKad1mRxUWol7Q+4zIKyHubmwMAI
	 K5BINF/PWHUniNS3W8diA99fXoMwsrLmZgLbo0uj/M51TMTCJWn0F+9k/obIKwty1Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351203;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=bA0Zl0KBaOZ1zXAjMbIMjecrVW4JAwqbgiCF+5XIGeA=;
	b=L/vtJXs/t1eXu46s59WloIVBY/wvKhhknr3V2HLJx5ostt0Za6bOA0Kv+DDPcaFvcJMy
	 JZtNIsm6fLwjUEzChAGRoQFwWou6geHMnNrr8Zgoajs6H0jvsZnd+5cCBcHP+KmISHTPl
	 xFHzMmKtvNmmXtuVoUUQR8eiBquwzo0GZGG+qYvTqtEWx+8fOiRE9pExMlxRH3Aduc9ej
	 DrAGgwJx0M+r6/wep6gpceS170JErskAif9z6c01scVnpTV7L4g9T6cKw0o3ymGeKoaar
	 5NRSukIj0luWOkVVpz2GkFCKu8DCwEX6ldo9kSYiHIuP7TtGby+JfGikisXAzCLKuJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IO3dgMar;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1943606A69D
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 02:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1943606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IO3dgMar
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796351202;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=bA0Zl0KBaOZ1zXAjMbIMjecrVW4JAwqbgiCF+5XIGeA=;
	b=IO3dgMarg20unhGS8IIkX6vhaDyyYlGX+nsh2eyWviv0qS3GXBvQFD+jgqGDbFHSSwy3uD
	WK6bLkPJJ1sr2+eX87TdhWQyEzEY5SMzVbjHtr71WEqrqQo90FbJ8jqb9l9XBxtvlkwwZX
	AvXo7QmfisyumiYvUDd517Yw7/wHgRg=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-604-UlZvSKHqNEK2tLCccL_Dqg-1; Fri,
 4 Dec 2026 02:26:38 +0000
X-MC-Unique: UlZvSKHqNEK2tLCccL_Dqg-1
X-Mimecast-MFC-AGG-ID: UlZvSKHqNEK2tLCccL_Dqg_1796351196
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2D1A5191BF1B;
	Fri,  4 Dec 2026 02:26:36 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 319D1180A1D9;
	Fri,  4 Dec 2026 02:26:34 +0000 (UTC)
From: Bruno Meneguele <bmeneg@redhat.com>
To: linux-crypto@vger.kernel.org,
	linux-tegra@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	herbert@gondor.apana.org.au,
	akhilrajeev@nvidia.com,
	thierry.reding@kernel.org,
	jonathanh@nvidia.com,
	thuth@redhat.com,
	Bruno Meneguele <bmeneg@redhat.com>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: tegra - Fix empty message check on cmac final()
Date: Thu,  3 Dec 2026 23:26:32 -0300
Message-ID: <20261204022632.462133-1-bmeneg@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

The fallback tfm is being called on tegra_cmac_do_final() with the assumption
that the message with nbytes == 0 is empty, however tegra_cmac_do_update()
always keeps the last block of the message, full or partial, in the residue
buffer for tegra_cmac_do_final(), while req->nbytes is always set to 0 by
crypto_ahash_final(), meaning we have a request with nbytes == 0 but
residue.size > 0.

Checked on a NVIDIA Orin IGX system during its self-test:

  alg: ahash: tegra-se-cmac test failed (wrong result) on test vector 1,
       cfg="init+update+final aligned buffer"
  alg: self-tests for cmac(aes) using tegra-se-cmac failed (rc=-22)

And no self-tests failures after the patch applied. From /proc/crypto:

  driver       : tegra-se-cmac
  module       : tegra_se
  ...
  selftest     : passed

This commit changes the check to use the residue size instead of req->nbytes and
also free the residue buffer on the fallback path, which was being skipped,
leaking it on every CMAC of an empty message.

Fixes: 0880bb3b00c8 ("crypto: tegra - Add Tegra Security Engine driver")
Cc: stable@vger.kernel.org
Suggested-by: Thomas Huth <thuth@redhat.com>
Signed-off-by: Bruno Meneguele <bmeneg@redhat.com>
---
 drivers/crypto/tegra/tegra-se-aes.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/crypto/tegra/tegra-se-aes.c b/drivers/crypto/tegra/tegra-se-aes.c
index 0fd1d7035899..122c3345b7e7 100644
--- a/drivers/crypto/tegra/tegra-se-aes.c
+++ b/drivers/crypto/tegra/tegra-se-aes.c
@@ -1647,9 +1647,11 @@ static int tegra_cmac_do_final(struct ahash_request *req)
 	u32 *result = (u32 *)req->result;
 	int ret = 0, i, cmdlen;

-	if (!req->nbytes && !rctx->total_len && ctx->fallback_tfm) {
-		return crypto_shash_tfm_digest(ctx->fallback_tfm,
-					NULL, 0, req->result);
+	/* After update, leftover data is kept in the residue buffer. */
+	if (!rctx->residue.size && !rctx->total_len && ctx->fallback_tfm) {
+		ret = crypto_shash_tfm_digest(ctx->fallback_tfm, NULL, 0,
+					      req->result);
+		goto out_free;
 	}

 	if (rctx->residue.size) {
--
2.52.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796337133;
	b=UbbV9vLw6k1ki2hIm99K4K9XI0yrJNDBT8XWXZA09R8pohn58f7SREgdgmwYMCGmnysJ
	 o+Bi0TBELoStF/ziyjtgfU8FMghvtWxOtArA3MDOloboOt2lu+T4a03AAt0JZi3UCY9Ik
	 3y1rkeiCRRidMUhbwSKW6PdiCrbplLOYcELCvqkbwOmhOVVmRAAx+uFEh/kiLTukc7Yyy
	 EE1en+gqvmXDqUhbbDS62OVQqY/u+cesnbGXtc2NJP97UnJOCGG0OKnXYLE5WerwiPkYF
	 ERtxigTMXYXZuh398HeW1N621+4XindzajiopZFvkWP3iXwvtDoVU/xZ1eo39hkNn9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796337133;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=DXeJh8gmI3xlXg0vTHyGh1qaZInrqs3wjutNkMx7fOY=;
	b=SkKaDOvkfgt6/MIIad53JGaSkDyTDJTdJyeXHGpH8/SD1cOYaKPGCVa82zEBzVcv898n
	 ow26+dLO4uSXPLnxbjyXWqg62PTRzJIJYyKxodGPpo27+P9o5RwekYj34Um8m6iUal3lq
	 XIgS88Ml0vyBtLb0YO1zQo5TIOmqri6a90p4IPe2qmgWaDlVWX1or7thAXPXG8PggYitY
	 KxtZsc5ESfDCKARA3NSr0CdTE4MqzYvOZTlk9QsOUnWCIY47hePud2111clLSLdKkV0xF
	 Zlo77JmqHUvUTwv5K/YYTcqtTpBeF8F9iOUOkXz8ORYT+XMkQ6ss/SXAD695gADTZtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I3Ft0+ZS;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF197606A334
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 22:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF197606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=I3Ft0+ZS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796337133;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=DXeJh8gmI3xlXg0vTHyGh1qaZInrqs3wjutNkMx7fOY=;
	b=I3Ft0+ZS4QMV5IoqPmS7XqlUHvG5hDupZVniVAPAxJanT1oV3U49PtpmRbAwTfQ3QN4PHh
	Npl/R+7oU1uJctH91gPxaV8MH1jYdCwbZYOheK/q8IRysH8qlwEuJ6xwoElOp7F9KX3Mlc
	wmDb5sfDefHN7dcOuBcGnSx09kdlDSE=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-224-MB2L59aeN42Cn_gC7zI9rw-1; Thu,
 3 Dec 2026 22:32:08 +0000
X-MC-Unique: MB2L59aeN42Cn_gC7zI9rw-1
X-Mimecast-MFC-AGG-ID: MB2L59aeN42Cn_gC7zI9rw_1796337126
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 3D36E18FDFCF;
	Thu,  3 Dec 2026 22:32:06 +0000 (UTC)
Received: from localhost (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 326583002D13;
	Thu,  3 Dec 2026 22:32:04 +0000 (UTC)
From: Bruno Meneguele <bmeneg@redhat.com>
To: linux-crypto@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	ebiggers@google.com,
	Bruno Meneguele <bmeneg@redhat.com>,
	stable@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH v2] crypto: algapi - add REQ_VIRT to shash/scomp type check
Date: Thu,  3 Dec 2026 19:31:49 -0300
Message-ID: <20261203223149.71733-1-bmeneg@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

Since commit 9d7a0ab1c753 ("crypto: ahash - Handle partial blocks in API"),
crypto_ahash_init_tfm() allocates a fallback for every async driver by setting
the CRYPTO_ALG_REQ_VIRT flag in both type and mask.

However, templates like cmac, xcbc and cbcmac validates the request with:

  crypto_check_attr_type(tb, CRYPTO_ALG_TYPE_SHASH, &mask)

which compares the whole flag word, including the previously set
CRYPTO_ALG_REQ_VIRT flag, and fails with -EINVAL in the current code because
REQ_VIRT flag is missing from 'type' during comparison.

The error propagates to crypto_ahash_init_tfm(), even before a driver's own init
runs, causing the driver to fail on its self-test.  For instance, on NVIDIA
Tegra:

  alg: hash: failed to allocate transform for tegra-se-cmac: -22
  alg: self-tests for cmac(aes) using tegra-se-cmac failed (rc=-22)

Considering shash and scomp algorithms always carry CRYPTO_ALG_REQ_VIRT, add the
flag to the type for those two directly, so the check validates every template.

Fixes: 9d7a0ab1c753 ("crypto: ahash - Handle partial blocks in API")
Cc: stable@vger.kernel.org
Suggested-by: Eric Biggers <ebiggers@kernel.org>
Signed-off-by: Bruno Meneguele <bmeneg@redhat.com>
---
v2: moved fix into crypto_check_attr_type() instead of each shash template
v1: https://lore.kernel.org/all/20261203210119.42352-1-bmeneg@redhat.com/

 crypto/algapi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/crypto/algapi.c b/crypto/algapi.c
index a6839e2a20f3..343e989a5a08 100644
--- a/crypto/algapi.c
+++ b/crypto/algapi.c
@@ -916,6 +916,10 @@ int crypto_check_attr_type(struct rtattr **tb, u32 type, u32 *mask_ret)
 	if (IS_ERR(algt))
 		return PTR_ERR(algt);

+	/* shash and scomp algs always set REQ_VIRT */
+	if (type == CRYPTO_ALG_TYPE_SHASH || type == CRYPTO_ALG_TYPE_SCOMPRESS)
+		type |= CRYPTO_ALG_REQ_VIRT;
+
 	if ((algt->type ^ type) & algt->mask)
 		return -EINVAL;

--
2.55.0


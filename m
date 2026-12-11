Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021033;
	b=E5FOvbc4AI0wS+zzdW7L0iLXF1mjtPny0lSX8ArtKjotikHOAh8cmd6Q5XjtYuEyojzw
	 Lcp5ioKzSewdoBrvGSpqyV2/F877Vz4U4aW8HvtpiOli8Rm7ewejXvPJAVEL1I/txEQca
	 erDrsmiiruWa5XGBkCJXVHbjQJTh7+Qp+DTKv6jqkvoqSoKeZ6ViWqxTVkuHrF7IduFLv
	 5W8T8ur2Ixi5Fnyub4UJA8TGWPT9Z8UFDmyryRZ/rJx1T8raXGQuUcrDa4SsrxUGMmXLx
	 dhiR/40xOIai4w7V4b+hy9cfblJVQprDpInDvu4mdjWZQ7MDs83tTgU83VfJjBIw0Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021033;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qmfk+Z7Pa+ryNO582tRywvq2bpNwsRYm7mV+69WDT/c=;
	b=DTmOyyIV0DckLFjsW1c4SIxAvv0KWrikvAOeAX2UJmY1m5AHd1nwDHAYAxV8XEcnohuz
	 5qju4nX6C5Lvr8J5JmbCVzy945u3spkUg/Oaqa4Vm/Sou/DRl9leUeWgphI/ruqojg/Fe
	 L2e4HNNOy1yUXLYNXYrqAF611hp3+xCRU/gVcWsAY9XyRNjVKpj8y2ULDWFj9oUGQqnHq
	 NpA7RiLOxd+PJaHdj/Nk9M8nh7/8BvsfCvKgbRKebd8XJS0NgM4pbwMp9mthjCUq0B0tG
	 h3AIRFuCViwvkucJSvaGFcE0XBQF5cbqtt897vtzNjZ7bl/9PznUfZsvK/zT7iuDaIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=HlpRK3aG;
	arc=none smtp.remote-ip=79.135.106.28
Received: from mail-10628.protonmail.ch (mail-10628.protonmail.ch [79.135.106.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432AE606A31D
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 20:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 432AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=HlpRK3aG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797021030; x=1797280230;
	bh=qmfk+Z7Pa+ryNO582tRywvq2bpNwsRYm7mV+69WDT/c=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=HlpRK3aGvHf1xVKZXH+RKOR3KvpwwU5PeCw1KqR63gNeXdQm+pw7lKyjxWSuT7U0Y
	 0octVLErUf9gmkuQIm5oI48+wcjlHGbE8DFFN62yTmaYt5cP7OHjLgb1y8p46UI6wv
	 4zSR/q/L+cs+l1vaCvBJnuD/27eNmapEZMeENKHp6fYWFEJrT9p/HuEiB7feYELabp
	 LVtLubqjH1EH3YkkD2VFFo6graTYfJllD5ZxijJTAHvTMHpa9WDLYFw3VZYqIcAwZh
	 lp4mN7cLaX6XfxpsnzcOoNJB0cclc+YmBlQiq7hejtemObGQHFUQnNVqH7xOyznSa/
	 9nQq3WSxzazcA==
Date: Fri, 11 Dec 2026 20:30:24 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Giovanni Cabiddu <giovanni.cabiddu@intel.com>, Zhiqi Song <songzhiqi1@huawei.com>, Longfang Liu <liulongfang@huawei.com>, "David S . Miller" <davem@davemloft.net>, qat-linux@intel.com, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v8 0/3] crypto: share and use the DH public key range check
Message-ID: <20261211202957.1456924-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 96cdcc5b5438eef5f2cbd86d772331316e04c3ed
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

This regroups three previously-independent patches into one series,
per Herbert's request on the QAT thread so Sashiko (and everyone
else) can review them together: patches 2 and 3 both depend on the
helper patch 1 adds.

1/3 adds a shared SP800-56A rev3 5.6.2.3.2 range check,
    crypto_dh_pubkey_in_range(), in crypto/dh_helper.c, instead of
    QAT and HPRE each carrying a byte-for-byte identical private
    copy.

2/3 is the QAT missing-DH-validation fix (previously posted alone as
    v1-v3), now calling the shared helper from 1/3 instead of its own
    copy of the comparison.

3/3 is the HPRE missing-DH/ECDH-validation fix (previously posted
    alone as v1-v4), with its DH half now calling the shared helper
    from 1/3 the same way; the ECDH half (ecc_is_pubkey_valid_partial())
    is unchanged.

v8: resending with no changes, to match version numbers with patch
3/3's commit wording change, in order for Sashiko to review.

v7: each patch's own notes list what changed.

v6: each patch's own notes list what changed, all found by Sashiko's
automated review.

v5: resent with a consistent version number across all three patches,
per Giovanni's request.

Ryan Prinz (3):
  crypto: dh - add shared DH public key range check
  crypto: qat - fix missing DH public key validation
  crypto: hisilicon/hpre - fix missing DH/ECDH public key validation

 crypto/dh_helper.c                                  | 62 ++++++++++++
 drivers/crypto/hisilicon/hpre/hpre_crypto.c         | 110 ++++++++++++++++=
+++
 drivers/crypto/intel/qat/qat_common/qat_asym_algs.c | 8 ++
 include/crypto/dh.h                                 | 15 +++
 4 files changed, 195 insertions(+)


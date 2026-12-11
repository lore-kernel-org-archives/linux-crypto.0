Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984323;
	b=CiCCnNtySj/hNJFs0W3+tmG/RLQjEE7JsCCwb1askI4lvPmNijHgWVFJGYWpX1imnHTk
	 TYkXUSNUEcN5VMDfVC8QguS3HPhQj5LCiM4JhB0XbIdl4bbMk6gaCOebx6Re+E4xZwIUr
	 xcZhke+keyy6LVuCnDAmnSUyYPc5oHRrJqGn9V25NJV0oMp8xy/P5VlrtY2EMZ8u0f3x8
	 zRPfFRloPVvK+30qiezB45HMjedW0NaHL6Y2gtTjA3H5utTV2kiYQ6pdkgiBlghAmofDM
	 kshzVlB8otcxdqbwIQ0NtZkdXe7idVaKzDMSPnBUmjAFAJBAuSIsokMlZH7nd1XFA9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984323;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IDVqO4mPpWBEh9B4fZ2CfVBKDZ3BrrSwtVG7BbIhsNA=;
	b=PURzVTu2/NWWIPkbOviOgGJ++SlsKHq6EBSCGPQEJ3yfW3kyCRU2Oe5H5HrBA4Y5QV3v
	 O0FF4sy9J2ElU3nmn5aNMjOffmyC8Adedg2xaiRAjRyAyK6qS45Uhl/vKjOX1ekk3M37m
	 4vUruLBfZ6fNxMGWKzUqnRho1IoQ9s9rsIcSe6gesDdUtfkAMMf/vrRMpX0tDDbJ5tAqH
	 9ToPSEwsWQUT+WdglGsQKWSM0B1kbi4eAN57zBaJww64yOwwsxGTI0PmWFwac1XTQnFHC
	 wZ2EC5kEuZCfMdRe4UJcBSKMeH5pWwMTL2uTrzS9J+D+RX0FcQ2CvNHlqjMl+lZoK7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=yFM9hrkN;
	arc=none smtp.remote-ip=79.135.106.28
Received: from mail-10628.protonmail.ch (mail-10628.protonmail.ch [79.135.106.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4116A606A31A;
	Fri, 11 Dec 2026 10:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4116A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=yFM9hrkN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796984320; x=1797243520;
	bh=IDVqO4mPpWBEh9B4fZ2CfVBKDZ3BrrSwtVG7BbIhsNA=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=yFM9hrkNlt8fOQUqzy7A9Lw8VmBqBTVscgIkx7heqOGjnqoBQfKzeyMOfb+oRjrpf
	 PsNZ37TqXve3Nxg/rspLh15F8OYRqZitwr/N1FPtDJtbXDz60ycijAws6wOFEOOG1F
	 /wQsVvO6ujO0GU2Jsx3E5PTQwV1viWVEfYu0B++0z9SBKoUH66mkOj9v+7fHRovEpu
	 dRcopnV9dG7F6MfsRcxYmz35rM/Q/LvVQ5ExAsiSVn1s8h8nRrzjhtH7txI4XlV71u
	 Dkf+FrnRfctSvEhi49MnQ4bYKhPy/scQJglh3vI91WAYtPoZoU6BlCLku0waOGN2lP
	 I9SW9k8tqJlJg==
Date: Fri, 11 Dec 2026 10:18:33 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Giovanni Cabiddu <giovanni.cabiddu@intel.com>, Zhiqi Song <songzhiqi1@huawei.com>, Longfang Liu <liulongfang@huawei.com>, "David S . Miller" <davem@davemloft.net>, qat-linux@intel.com, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/3] crypto: share and use the DH public key range check
Message-ID: <20261211101811.1378827-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 4a4b4e69f578cccd872c5545c30d814d67742958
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

No functional changes from the last individually-posted revision of
any of the three patches; this is just resending as a linked series.

v5: resent with a consistent version number across all three patches,
per Giovanni's request.

Ryan Prinz (3):
  crypto: dh - add shared DH public key range check
  crypto: qat - fix missing DH public key validation
  crypto: hisilicon/hpre - fix missing DH/ECDH public key validation

 crypto/dh_helper.c                                  | 32 ++++++++
 drivers/crypto/hisilicon/hpre/hpre_crypto.c         | 124 ++++++++++++++++=
+++
 drivers/crypto/intel/qat/qat_common/qat_asym_algs.c | 43 +++++++
 include/crypto/dh.h                                 | 22 ++++
 4 files changed, 221 insertions(+)


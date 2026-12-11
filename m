Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017750;
	b=hrirFzEYOhNFhsgUiJMtAUy97mgoQIDOG9zev1wSZD3r6XSfEHiJGTyY6vN810n68Hsz
	 xR3IZ2sVK4n78mCgjYgYt9HIXNPM7/IlIy8LG/2k4LOm2/g2dd8gNsiLHHYjuHytj0dN3
	 eksooXpd6/NMd7b9fd50Izlo0kQZMfC+MiCIVbfV376Ca/288+lpnn2rYhx8M0LOWetxQ
	 Z+EQd9To8w6/Mm34k1jjvu5c6DOOa4m59wvPGW1iau274ST5otOu6rDJX7EgiwcuF1v/J
	 vaZjxel03NAP498kMG70UrmIyyzHT1xTZE7VwBIAyzx1voaFL+Z6YQj/azElJcvFqfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017750;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/ZFDSOw9G6sMvw/CJG6trzwJpCQmfBz2C/dCI8yMedo=;
	b=j5wPGCsRceGqjKKnFj35xSvIMxAmM8H1F9GP4sTJ6NHu/zdAvFmd5EJsYtn8cih18jR0
	 SUfQDLFNe8NMcCGQF2uH7tv1NCXVhxgNrHJVa0FAUJfb6/7NhWNiRLjsvIplhysEQzEd+
	 BLZ4t0VSVoqrcZ2g2otZZgcZmIi16rWium0hgFN4+xZQTK7PZ1VQcoIoCxKR7pTJDEFzu
	 Dy6QkDahaaGuvVp/CmYWGEw2lXsIHJjhZTyjeVzb0PmlfZxAFJSAI5AAkQXjnWcZpANgI
	 zyeew2da1Ld4VHcW/SI7SF5l8x510vqVNPv2x/uFKpz7RS2U0acfQng2t3pKD113n0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=f1NeRuHU;
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FA5606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 19:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8FA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=f1NeRuHU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797017747; x=1797276947;
	bh=/ZFDSOw9G6sMvw/CJG6trzwJpCQmfBz2C/dCI8yMedo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=f1NeRuHUM6vPYSW+UZZ9HP9wXKomXTTtx+bkzwkPcjqzpDej10cuOfM4LDmbHj0PF
	 sXySnI5SquZ8R38PMhxLFYDZoJreVNkmS/Tp++SPaOPZKJGiZOSG16flXvEBmXfObQ
	 Q0vdzNJ4Epz83C6qC2L5cNv3/D8fUJ7P5GdfCC2E49iIuMinu06cDuPZSWoFJYzhrF
	 V4F44K4G44nASizERSNgYUQgqIiCnz8PU0UtYXKGCAt58MW//m/TPCuRIuNqcRJl6a
	 8wMa6hmxx5jMmQ5W3ntgR2bbaRze5LRc2WevCkM1kRv74gTxwqf3m6K/7BOxwYWhZC
	 VnTqxXFjSkBvg==
Date: Fri, 11 Dec 2026 19:35:38 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Giovanni Cabiddu <giovanni.cabiddu@intel.com>, Zhiqi Song <songzhiqi1@huawei.com>, Longfang Liu <liulongfang@huawei.com>, "David S . Miller" <davem@davemloft.net>, qat-linux@intel.com, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v7 0/3] crypto: share and use the DH public key range check
Message-ID: <20261211193512.1450839-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 01ffe5a79fa9cdde9c2a40b653b7b4e5786681e3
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


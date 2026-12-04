Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419555;
	b=LhFi5ORn0qXg5qdfE9kUMKokXqfCGKey8Q0XXQzm/TNOYNw0TqbPUJR95kaa4L1X0k+J
	 FyjmtbOXwsfqKWRLa1SZ5y3H4SoGzI/VTX8ijU6C0VuulEetsSykgua5ynkwxf+jFeUFJ
	 RrncO/sGNRnjqnSPMdJNk2zis9/L1Xw5KfJreQkd5e6D9PGNdpUS/0Mo1Od41gZFmPHpS
	 B9SCcRuHFiGPp5daQLr8oJ83TVL/4UgBK2k4Xod/lPh0/FxD9CmYKm9E4nJr7Ya3hiasC
	 SLpNKTlb6Y7u/I/VYa5LtgDfe6mvgbUeRJFyzZhelUzuL/hYHXQN1hHd1KkJ9cI74vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419555;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qj0UHtm1RQl3P/fncGLX4lIMSUOSvcjA8Koqwg9C7xE=;
	b=sAibTRXQqpwqlaUpf5KWoNZB+Fq1v/yNu0cA3koBRsPL1E4mw1K+0liEXngJpxZXuW6Z
	 6MzWlUiwtcHN2vrTUIWJKr/1R40V5YbZ6XaxiaG/2Ygt79hUupvL6T2K7C9H7xICr0X2A
	 n3eKvvt/L2tC5Kpm7IUshubVw2FuOgrSRfef8tnQUWa6bl8MO5l1u6tNoZ12oOX6kCL5I
	 Yyxw1TgVd2GSUeUhg0j5CE8TVN5mUt/rILNmzvnVLcOMGFyXndvUTqHa9zkKzPZ7hwuDR
	 qCKWzQLrFljZv4hPUh7IFtjSzb+yUd1I9Zfk7rrR+TiCGSJj8FcUOLz4NJZ7MJo253Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=KX7DUc19;
	arc=none smtp.remote-ip=109.224.244.17
Received: from mail-24417.protonmail.ch (mail-24417.protonmail.ch [109.224.244.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277D7606A32D
	for <linux-crypto@vger.kernel.org>; Fri,  4 Dec 2026 21:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 277D7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=KX7DUc19
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796419552; x=1796678752;
	bh=qj0UHtm1RQl3P/fncGLX4lIMSUOSvcjA8Koqwg9C7xE=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=KX7DUc19HcS1mNkz3pcjhIkb0RvFqt3xCGVYdesprFpd6bE916W2IFsnENyGsiDrm
	 LDSUrf3WljpwUJ0uKRXpgbIjJpkDKhxOHyVydDHACYjK+fZ0mdqpU5mlkkwV59Dr2R
	 lsDPp3ww0QcN8xSlzLFf5rlTcCA/YVMY15Lj7PdBmoVFQsBM4UA0yKrIwscdYW1xpw
	 5tDCKmu4qoQ4klgen3afs/BcJaPUNqoMQKYi4qcLYpPnzI/FQGDA1eUmlPt9WwApfc
	 0U8QuxmBWdnsi3B03cWTf4KUZuWnkbYBnT2s5M6hBsX64JCm+WjkoXfd7JudBHaQ2b
	 umSqCZBq6ZxVg==
Date: Fri, 04 Dec 2026 21:25:45 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Giovanni Cabiddu <giovanni.cabiddu@intel.com>, Zhiqi Song <songzhiqi1@huawei.com>, Longfang Liu <liulongfang@huawei.com>, "David S . Miller" <davem@davemloft.net>, qat-linux@intel.com, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] crypto: share and use the DH public key range check
Message-ID: <20261204212522.667547-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 8c8ea600b9d48c4cedede5c77009bf3578612953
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


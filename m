Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992332;
	b=kd+mduCM/EV0FkOaCKQy6JZ2g1EHcFlWHpoyguPmT5MIUeKcxfigqqqPCLcAOwR2cw5G
	 50uLjeQicy/bmVNRsgZOUlpDTgKUs4ZDPNIfVupcWKsgZEzGUWuIiLcUUpjnVpU4zU+ti
	 W2Ycz0czgZEym0VmuIzAGxJqRkMYGyC9k6SIphO6Ug3AKXCJ/Sf0fFDjhfl063fygOTYx
	 F6mhiI01pfLs7OghxoR0YOKb2gpAHGRY3BKSxaynGBzVK+ezqxzaS/PBOZyOETruCv+Q0
	 NrK26DkOsmUDySK5jh7yP3BmZVt8XU5kcqiaa7nyTSyyd/0zVrYx1JV3x30WkMKBfoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992332;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=utWzcYl6fEn3OFUSRJ4ieRiq1PzRwoswQdyE1II+WBI=;
	b=m5BHHZQRO9Z6QoGijZlmzvG8aZR75bj1aPVCzodWKL0kzL803LtIpVFHLwA3ihLixEir
	 XliVMHLiFc8b+PM7qVgrwvBHrdzqVfNjOdzFHyucEtdtRMcSiR1kqK0aO3EQ6ZQX90F3u
	 B6U6IEZYjjUQp01r5O9gNJIrVi+SM4i6X+J1tdoyKa9kwmE580p7gcuAhpbqajhANkMIB
	 Uvvk2ONIswdC0SnniDWBBcg/a9Ro299Lc3aC4QXjprslCfSTho90T+Ki92D1Zn2h0Njna
	 mmbqj56a6IVMqh4uAyUOMBjTa1gHCtxwi04xWWDgQXw5d2WWoFPDyfeFxnOvdk2Ec3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=INOYW+E8;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818BE606A31D;
	Fri, 11 Dec 2026 12:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 818BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=INOYW+E8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796992319; x=1797251519;
	bh=utWzcYl6fEn3OFUSRJ4ieRiq1PzRwoswQdyE1II+WBI=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=INOYW+E8dSyGiV6mvNGKdk5B0MT/Rwf6tSIPWE4wlnHngfy/ukBt56TdnLJxiFaia
	 5ihnsJUyr1I5UcXsySpExnYzs4koRwe+utbNIw1aDTlv+/6c+Drd//w936bnDKgSVq
	 7XhnrDEDHnX12SyD1VhDDZlTEwwOXxv1MrvfSvI63ihb3uUQsmCly2P0D/bL22Cw7l
	 t/Kw/jeWq8L5toMdMZX2Bv94Kl5uwhXmx8W5HfPqjNzCtjvHXBOQgT1g4AvI9Gi1Xx
	 iTBpQ4U5o+bVB3jc2tb6AvTZv8ZxuTVQS8nmyHgeFs8yjMgeWxuK9AxvsqgdBB/0ay
	 rXkUOZCKND3CQ==
Date: Fri, 11 Dec 2026 12:31:50 +0000
To: Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Giovanni Cabiddu <giovanni.cabiddu@intel.com>, Zhiqi Song <songzhiqi1@huawei.com>, Longfang Liu <liulongfang@huawei.com>, "David S . Miller" <davem@davemloft.net>, qat-linux@intel.com, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/3] crypto: share and use the DH public key range check
Message-ID: <20261211123131.1396122-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: da4f0cfcfd721d49e37fa360dc82e598d1cc8f62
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

v5: resent with a consistent version number across all three patches,
per Giovanni's request.

v6: each patch's own notes list what changed, all found by Sashiko's
automated review.

Ryan Prinz (3):
  crypto: dh - add shared DH public key range check
  crypto: qat - fix missing DH public key validation
  crypto: hisilicon/hpre - fix missing DH/ECDH public key validation

 crypto/dh_helper.c                                  | 44 ++++++++++
 drivers/crypto/hisilicon/hpre/hpre_crypto.c         | 110 ++++++++++++++++=
+++
 drivers/crypto/intel/qat/qat_common/qat_asym_algs.c | 30 +++++
 include/crypto/dh.h                                 | 14 +++
 4 files changed, 198 insertions(+)


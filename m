Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.44.136.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950207;
	b=OOODDSRmrIi/EpCwD3VYCfb+5hSM763bakBL4018QJQd+7vohtkdTdeDv/kD4U6Lf/pI
	 Z0PmABh/ZZ8a381R6X2LOtkCi8xrc0GRFRXEdxYtba3b4dLdCmK5xZmkF4DuV5X+ptgG1
	 MRWuEDuYz1An0IJRzQYDa8PftRmKFozzr6kYSP3Ta7ihZLjIGtJy/hCrHIvmdv0D6bl26
	 SB4JyF79UdgNIqjQuyZbuDccQkEyw1aIBafnVlnEf3NS4jjBn6yqMwoYwFH+lqu9ip6Gi
	 WSBd2EjJEj3Inmgd3et22Y4Mqe/lomYuCYLRH9GBihL+SYBOmprP0kEr+RJ3a1+lYJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950207;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:
	 Content-Language:To:Cc:From:Subject:Content-Type;
	bh=k/PVFKywo69fy3RP90OUGu5Dn26f9qEuf1EIgFkLl0k=;
	b=KA3yt6WeSUyMa986NNVKavzR1/wffKMTlZc8Z1Bw+NbqeHSKRKmKtMBPVNk+IwHDFhQZ
	 WmWqu116HF6h5Uk+ayNQuNR+msCk6e3DorJh/AOqof5mllzDj+svvKdr0bDX2tGwCQqWK
	 8KdGBeO4VVGxbp/gYWAlzI5MtQNvlHvYPyUdrlJwN49BVk6J1tl+vVGyC/JdGHq9/SRif
	 fdY4Tupmin+lsRpWh+QBgVs2PW7IMfwGbAILYsh7U+/o8/NO70/49rJuZKKP01BXolM+Q
	 tE1r8pLYU6KZCI9CRpA0fy8Az+p/MwAPjPn8/3gSINIbanfCQsTqSoBYTd5j+Kx8zyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=torsten.dev;
	spf=pass smtp.mailfrom=torsten.dev;
	dkim=pass header.d=torsten.dev header.i=@torsten.dev header.a=rsa-sha256 header.s=any header.b=GSB65dhg;
	arc=none smtp.remote-ip=96.44.136.213
Received: from mail.torstenschmitz.com (mail.torstenschmitz.com [96.44.136.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E2F7606A31A
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 14:36:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E2F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=torsten.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=torsten.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=torsten.dev header.i=@torsten.dev header.a=rsa-sha256 header.s=any header.b=GSB65dhg
DKIM-Filter: OpenDKIM Filter v2.11.0 mail.torstenschmitz.com 9625C1F95F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=torsten.dev; s=any;
	t=1797950206; bh=k/PVFKywo69fy3RP90OUGu5Dn26f9qEuf1EIgFkLl0k=;
	h=Date:To:Cc:From:Subject:From;
	b=GSB65dhgJURhVdUxpT55zt1TtJPV3xvKr6s0c92cD9d+BC2r0LnKnQLerW8578uAe
	 E+P8HPdg3btYqql4D+uxLBeE9eJ7BbaUsNqsEuAgM32be5J9C7OPVu82bkNHQ4lTBY
	 tVG4TsdqAdSXGDjr4tjhKVRBIBUb7nI2CzAIkjjG8b7L41wQ8NYJqhYHnj6MQ50fXN
	 P390JFkaKldwvFhbrnn6P5kkZQDTuOPdjxgA7mbWV3vfU9vJJaGqu60OAmXHR5xw/b
	 3Vjx5AeFdWLvhv4TanSNKCnyppTtEg2PAfTmbR7xoekKJWzTJiN0mKwGzB0BSJPHQD
	 HqLELEbwiqz1vOKaIGxNxq3O8DsQ/a7AmTnFT+iiNdiDxjT0gNHdHwtsVMKlytGDqF
	 ysBCRj33LB7jRNMElB93Gnl8gHI61lPdRkZMys9Obxy0apka5fID5vjEd6FhS/4uqY
	 UeyaVZIyR8pX3KdeO26ZT48B9J503ZIZqjUTo2+TmNpN3CoyZWShHHR4R1tVVzAYDF
	 TeC29zDRkfCx3TpQI/lwpF+MQL0Or0NLtvOIqgxcv7JBd1BDmDJvjoguTjTmsQIZ+1
	 C4Y7Ahqfzd3B+75wPmfrV0azcVwRKl8WJrVbL6QSAbg0FIgfo2LQMJNhs7nmyGuL5b
	 /7ovsyaJoKAZIV0zJg5uvFJ0=
Message-ID: <2a839e6e-b398-4a48-bb5d-43961a73de65@torsten.dev>
Date: Tue, 22 Dec 2026 15:36:43 +0100
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Language: en-US, en-US-large, de-DE
To: linux-crypto@vger.kernel.org
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
 Eric Biggers <ebiggers@kernel.org>
From: Torsten Schmitz <git@torsten.dev>
Subject: [PATCH] crypto: af_alg - allow gcm(aes) for priviledged processes
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------0CDCGVmTnFy80HL0Y24mORjn"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------0CDCGVmTnFy80HL0Y24mORjn
Content-Type: multipart/mixed; boundary="------------ELsrc1hb8kzelf5gZCk8JoKw";
 protected-headers="v1"; hp="clear"
Message-ID: <2a839e6e-b398-4a48-bb5d-43961a73de65@torsten.dev>
Date: Tue, 22 Dec 2026 15:36:43 +0100
MIME-Version: 1.0
Content-Language: en-US, en-US-large, de-DE
To: linux-crypto@vger.kernel.org
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
 Eric Biggers <ebiggers@kernel.org>
From: Torsten Schmitz <git@torsten.dev>
Subject: [PATCH] crypto: af_alg - allow gcm(aes) for priviledged processes

--------------ELsrc1hb8kzelf5gZCk8JoKw
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

VGhpcyBwYXRjaCB3YXMgc3VnZ2VzdGVkIGJ5IHVzZXIgbG9xcyBvbiB0aGUgYXJjaGxpbnV4
IGZvcnVtLCBhZnRlciBJDQpyZXBvcnRlZCBub3QgYmVpbmcgYWJsZSB0byBjb25uZWN0IHRv
IGFuIEVBUC1UTFMgbmV0d29yayB3aXRoIGl3ZC4NCg0KSSBoYXZlIGNvbmZpcm1lZCB0aGF0
IHRoaXMgcGF0Y2ggbGV0cyBtZSBjb25uZWN0IHRvIGFuIEVBUC1UTFMgd2lmaSB3aXRoIGl3
ZC4NCg0KT3RoZXIgdXNlcnMgb2YgZWxsIG1heSBhbHNvIG1ha2UgdXNlIG9mIHRoaXMsIGJ1
dCBhbGwNCnJldmVyc2UtZGVwZW5kcyBvZiBlbGwgSSBmb3VuZCBoYXZlIENBUF9ORVRfQURN
SU4gdG9vLg0KLS0tLSA4PCAtLS0tDQppd2QgdXNlcyBhZWFkIGdjbShhZXMpIGZvciBFQVAt
VExTLg0KDQpDb21taXQgMmYyMDRmZTcxOGY1YmY1ICJjcnlwdG86IGFmX2FsZyAtIEFkZCBh
Zl9hbGdfcmVzdHJpY3Qgc3lzY3RsLCBkZWZhdWx0aW5nIHRvIDEiDQpyZXN0cmljdGVkIHRo
ZSBBRl9BTEcgaW50ZXJmYWNlIGJ1dCBpbnRlbmRlZCBmb3IgY29tbW9uIHVzZXMgY2FzZXMg
c3VjaA0KYXMgaXdkIHRvIGNvbnRpbnVlIHdvcmtpbmcuDQpIb3dldmVyIGl3ZCdzIHVzZSBv
ZiBnY20oYWVzKSBmb3IgVExTIHdhcyBtaXNzZWQuDQoNClN1Z2dlc3RlZC1ieTogbG9xcyAi
aHR0cHM6Ly9iYnMuYXJjaGxpbnV4Lm9yZy9wcm9maWxlLnBocD9pZD04MDAyMiINCmZpeGVz
OiAyZjIwNGZlNzE4ZjViZjUxOTAxM2NjMjUzNmFkN2JiMmNiYjUxNjYxDQpTaWduZWQtb2Zm
LWJ5OiBUb3JzdGVuIFNjaG1pdHogPGdpdEB0b3JzdGVuLmRldj4NCi0tLQ0KICBjcnlwdG8v
YWxnaWZfYWVhZC5jIHwgMSArDQogIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKQ0K
DQpkaWZmIC0tZ2l0IGEvY3J5cHRvL2FsZ2lmX2FlYWQuYyBiL2NyeXB0by9hbGdpZl9hZWFk
LmMNCmluZGV4IDU1NzRlMmQ3MDUzOS4uYTVjOWUyOWI2NGJlIDEwMDY0NA0KLS0tIGEvY3J5
cHRvL2FsZ2lmX2FlYWQuYw0KKysrIGIvY3J5cHRvL2FsZ2lmX2FlYWQuYw0KQEAgLTM2LDYg
KzM2LDcgQEANCiAgDQogIHN0YXRpYyBjb25zdCBzdHJ1Y3QgYWZfYWxnX2FsbG93bGlzdF9l
bnRyeSBhZWFkX2FsbG93bGlzdFtdID0gew0KICAJeyAiY2NtKGFlcykiIH0sIC8qIGJsdWV6
ICovDQorCXsgImdjbShhZXMpIiB9LCAvKiBpd2QgKi8NCiAgCXt9LA0KICB9Ow0KICANCi0t
IA0KMi41Ni4xDQoNCg==

--------------ELsrc1hb8kzelf5gZCk8JoKw--

--------------0CDCGVmTnFy80HL0Y24mORjn
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wnsEABYIACMWIQRMpOqePWDlKaOAKrKnmo2VeeZXBgUCayqK/AUDAAAAAAAKCRCnmo2VeeZXBmny
AQCYvWy0I17h4I2xuyKg4Bh9gYwLPtF19TypCe0dZv6XUwEAqUf3bfuGDyB0OEM2/BicPQe6w7Rz
SzenBMr18g3KbAI=
=twsa
-----END PGP SIGNATURE-----

--------------0CDCGVmTnFy80HL0Y24mORjn--

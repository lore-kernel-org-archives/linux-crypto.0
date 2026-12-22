Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961036;
	b=RH7EMCAuNs2cbZKgX0ZIsFXHKGLtBbfxMWox/xMFkC6BCQ489NnOncQw4bMxNsWPUlun
	 aq8umwt+RZXEvoD6Z/7kgh9jrsq/L/5DNdVSLifpDrmCDMF02daSchTrAD03I+DapNUYS
	 eR+DsoBoD96WAud82vMQzUc9WLf2VAOOXxHek6+CWIpgVTBMqVc+4P/7lO7I2BafKIVsw
	 LgpLH07IeXObjMw5qtvBeiduAvT35XGfTf12cHhZBjEAwJsVDUtKLfPREbry24+/TyGPK
	 ERtkXP/GUT11Xcc/dBQ+CuEcPH2EPRgNk3OlKyOuBEnSbFd5IbEQuIzFm2KKH489xTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961036;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gttTlly2Q6IOyW8OL3ioAvp65o5VXJLgwc5Yi6HgLkM=;
	b=L3y7q0iK7H14R8l8ASvmDLTdvtFAWTKnoz+fKf/i97Z+UczprPp5FTRSpiZ23yI25nDd
	 ah0+7i6Kdm287WH7fZkBh8pkhJwBVDrIw/3TeSwiWSilm0MzLcxlZfOeq3rKGi7artwv4
	 z9NoYwjKSIeAmnJareBZJ4fWphpELGnfU1y1cU0fOw1GnOiUWkGfthxSVmHmVJ9mi60qi
	 Dm0r8vNirWQErdDI3FGV2aUnXVqzLryrppIxbbvyq/H8Jdoo2WafdR9gM9bGYocEszm72
	 M4nTfPdAtOmHtYuEIwmvQplQfqFrePbN2rtjgcbPMFH7XzAazcY5zj5k9XVF2IgE31w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=RxakikYC;
	arc=none smtp.remote-ip=109.224.244.17
Received: from mail-24417.protonmail.ch (mail-24417.protonmail.ch [109.224.244.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CEF1606A31A
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 17:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CEF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=RxakikYC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797961022; x=1798220222;
	bh=gttTlly2Q6IOyW8OL3ioAvp65o5VXJLgwc5Yi6HgLkM=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=RxakikYCxBaQ/GqNc+3sYESDTmBHGBo4MaQX/BSKSyjvzRC9uTL8NxFJ75vB+BPJ/
	 NSM4YjirS0FXPcQIqTBGERAfoIB8wRCXEGJIgz2sfVGvtaQsI3g+MWoGoebwFUrN1g
	 WMvx/F2ke9SPcmnx4R+/QhtTkjUYoUxFKnJsIyCD0rG6Yyni7JBmBUPQpeBD4wl38d
	 3sDIq8gYhp/WJAUaYW293Ni7AMDurzeXpnkf6oIfxdyFuYRKvYdoqf/k3WFq/qFU1W
	 E2Oh+IdpBQhTKxwjAJ8Td/5KN8wsD4eTGsKmBSuKwXgLIEuHDG8vpcHDr1qFZ1CS+E
	 lxfs54kSsMe/g==
Date: Tue, 22 Dec 2026 17:36:57 +0000
To: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>, Herbert Xu <herbert@gondor.apana.org.au>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: "David S . Miller" <davem@davemloft.net>, keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, Ryan Prinz <rc4d5a@protonmail.com>
Subject: [PATCH] crypto: asymmetric_keys - fix OOB read of PE section data in pefile_digest_pe_contents
Message-ID: <20261222173631.2649876-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: c3b56bf05ce5264b11cc9e02c8c317a5af2ba0d4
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

pefile_digest_pe_contents() hashes the data of each non-empty PE
section using data_addr and raw_data_size taken from the section table
of the untrusted image. The parser bounds the table itself but never
the per-section fields, so a crafted PE can make the digest loop read
up to ~4 GiB past the image buffer.

Fixed by rejecting, with -ELIBBAD, a section whose data_addr is not
inside the image or whose raw_data_size extends past its end.

The digest loop runs after the PKCS#7 signature check but before the
computed digest is compared against the signed one, so the caller only
sees the ordinary digest mismatch.

Fixes: af316fc442ef ("pefile: Digest the PE binary and compare to the PKCS#=
7 data")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
Reproduced on a v7.4-rc6 KASAN build with a test module that calls the
in-tree pefile_parse_binary() and pefile_digest_pe() directly, bypassing
verify_pefile_signature() and its PKCS#7 gate, on a crafted PE
(pelen=3D0x400, one section with data_addr=3D0x3f0 and raw_data_size=3D0x10=
0,
so the section extends 240 bytes past the image).  The parser accepts
the crafted section table and the digest loop hashes past the end of
the image buffer, which KASAN reports as a slab-out-of-bounds read
immediately past the allocation, and the call returns -EKEYREJECTED.
With the patch applied, the same input is rejected with -ELIBBAD
before the out-of-bounds bytes are hashed, and the KASAN report is
gone.

AI Disclosure: An AI assistant was used to assist with the
analysis and testing. I have verified the issue, the fix, and the
test results myself and take responsibility for this contribution,
per Documentation/process/coding-assistants.rst.

 crypto/asymmetric_keys/verify_pefile.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/crypto/asymmetric_keys/verify_pefile.c b/crypto/asymmetric_key=
s/verify_pefile.c
index b83d1f1e19a3..a05788b91ee2 100644
--- a/crypto/asymmetric_keys/verify_pefile.c
+++ b/crypto/asymmetric_keys/verify_pefile.c
@@ -297,6 +297,12 @@ static int pefile_digest_pe_contents(const void *pebuf=
, unsigned int pelen,
 =09=09i =3D canon[loop];
 =09=09if (ctx->secs[i].raw_data_size =3D=3D 0)
 =09=09=09continue;
+=09=09if (ctx->secs[i].data_addr >=3D pelen ||
+=09=09    ctx->secs[i].raw_data_size >
+=09=09    pelen - ctx->secs[i].data_addr) {
+=09=09=09kfree(canon);
+=09=09=09return -ELIBBAD;
+=09=09}
 =09=09ret =3D crypto_shash_update(desc,
 =09=09=09=09=09  pebuf + ctx->secs[i].data_addr,
 =09=09=09=09=09  ctx->secs[i].raw_data_size);

--=20
2.51.2


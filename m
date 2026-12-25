Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198029;
	b=Xdu/qG7fhSqwV6nvd8wMXIYsdGi90WwMpFTIhNuAtSsbUz+c5s5qTCF+5mN8uoQ/LsCD
	 ahYgeo0uJPiX6rejcHT6RzYlbJIL57LrW5ODQR7VTQuyjNKc6P91iZNhV9P61EsBcNj/r
	 /GaeHODE6x05YIs6uuAKIr+F4cIOKz2OSPIFKbg6iTh0hiP1naQ+5FqX9r3MEaov/x7jB
	 gSoC+6T1quxgpAAsklQR6dG4H8WShRy1xaDWea4YKn7XSzTkLPbTjgYr49+6VS11h2qiN
	 b4/UUJe9eW2Psrk5GyF/RqQyewrqZzhL1G++Gpl261lddFwJWsHGz1Dy+ffrUNnHJ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198029;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5PzkcqRWdSJl9+wo1DhwLGmA7K62r5NtCxqWimzszAU=;
	b=USapaYbyMiVNjk/4FUC2XOw979xs/4JwxNRXrAmdsI37q/zbzJFsBLsSgI3mPgy+yKey
	 taHr4AHmSo38RKDSn1FNLj2M5QFInl8GxssZBmMu/W8b/144Y+7mADFoIMuz2wqeKA0qg
	 wbhvvKQW+UZZGv6meRgzxgT4ltUK7kW6c3yimQhJ9llDiv1E4nyFY79dbFOJVJGBvmQLP
	 MJmbT2rrSk1VxmfuQMS2JdD9dsIQD17P8137BMvl5kKa/OLLszCRTz657+VXLGbiCC1ib
	 U+GtVhewYjYtn6nES9HRyhUf9sL9a7HuZz9Tw1waSron5IVyU48jhk0pZviFya0Sgyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=J8rbrxob;
	arc=none smtp.remote-ip=185.70.43.102
Received: from mail-43102.protonmail.ch (mail-43102.protonmail.ch [185.70.43.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7AEB606A31A;
	Fri, 25 Dec 2026 11:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7AEB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=J8rbrxob
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798198026; x=1798457226;
	bh=5PzkcqRWdSJl9+wo1DhwLGmA7K62r5NtCxqWimzszAU=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=J8rbrxobxbx4TxRb8VjCHuEsFV/9KUxT8gQKbdIngKKIqqoUTG/oaUpfuWUPMLfsD
	 t0XRRFrv50nuZZa52JuaEj87nM7n37+Q8e+APm+pvwykStNkVBg3FXoflucg7Q8cLa
	 ADX9JTw0/oxw1VE7+RSQH50j97liuE0XzvYYvDzC+HZxBbBaqPd04sPVJYFZtHefqD
	 gj3TFYVKX638TYmsSPreQEo9CLPV9KL1gDcxkcFZ6JtwYRsYU3mBPuslkSeQzeTCWI
	 NfFFPS+quwqKmkvN4pL3DDdq8fQ7L6Uk/S8zzHfxrdI66a7HumEdFlCjaFMic89lLA
	 iKCDunvEbkLCg==
Date: Fri, 25 Dec 2026 11:26:59 +0000
To: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ryan Prinz <rc4d5a@protonmail.com>, Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v3 1/2] pkcs7: Fix digest export for ML-DSA signatures
Message-ID: <20261225112638.3254756-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 287729bf76f48f91e962f26cc553acdd1f3d99ea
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

pkcs7_get_digest() hands callers the digest of a message's content.
Its only in-tree caller, ima_collect_modsig(), checks module hashes
against the binary blacklist with it.

Since f3eccecd782d ("pkcs7: Allow the signing algo to do whatever
digestion it wants itself"), ->m holds the data to be verified for
signature algorithms that digest the data themselves, such as ML-DSA,
rather than a content digest: the raw content when the message has no
authenticatedAttrs, or the re-tagged signedAttrs blob when it does.
pkcs7_get_digest() consequently returns -EINVAL in the former case
("No digest available") and the signedAttrs blob in the latter, which
is not a digest of the content.

With authenticatedAttrs, pkcs7_digest() has already verified the
messageDigest attribute against the digest it computed over the
content, so return the attribute value in that case: it is the content
digest under the signer's digest algorithm.  Without authenticatedAttrs
there is no content digest, and -EINVAL is still returned as before.

For algorithms that don't take the data directly, the exported digest
is unchanged.

Fixes: f3eccecd782d ("pkcs7: Allow the signing algo to do whatever digestio=
n it wants itself")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
v3:
 - Resending unchanged together with a reworked patch 2/2.

v2:
 - Resending unchanged together with a reworked patch 2/2.

Verified dynamically in QEMU against the current tree with a
detached ML-DSA-65 message signed by OpenSSL 3.6.5 with signedAttrs:
pkcs7_get_digest() returned the 107-byte re-tagged signedAttrs blob
under the signer's sha256 instead of the content's sha256.  With this
change applied, it returns the 32-byte sha256 content digest instead.
The certificate in the message verifies.

AI Disclosure: An AI assistant was used to assist with the analysis
and testing. I have verified the issue, the fix, and the test results
myself and take responsibility for this contribution, per
Documentation/process/coding-assistants.rst.

 crypto/asymmetric_keys/pkcs7_verify.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git i/crypto/asymmetric_keys/pkcs7_verify.c w/crypto/asymmetric_keys=
/pkcs7_verify.c
index dc9b69478a52..1a44b70ed9d3 100644
--- i/crypto/asymmetric_keys/pkcs7_verify.c
+++ w/crypto/asymmetric_keys/pkcs7_verify.c
@@ -156,8 +156,20 @@ int pkcs7_get_digest(struct pkcs7_message *pkcs7, cons=
t u8 **buf, u32 *len,
 =09=09=09=09 * intermediate digest. */
 =09}
=20
-=09*buf =3D sinfo->sig->m;
-=09*len =3D sinfo->sig->m_size;
+=09/*
+=09 * For a signature algorithm that digests the data itself (e.g.
+=09 * ML-DSA), ->m holds the signed data rather than a digest of the
+=09 * content.  With authenticatedAttrs, the content digest has already
+=09 * been checked against the messageDigest attribute, so return that
+=09 * instead of the signed data.
+=09 */
+=09if (sinfo->sig->algo_takes_data && sinfo->msgdigest) {
+=09=09*buf =3D sinfo->msgdigest;
+=09=09*len =3D sinfo->msgdigest_len;
+=09} else {
+=09=09*buf =3D sinfo->sig->m;
+=09=09*len =3D sinfo->sig->m_size;
+=09}
=20
 =09i =3D match_string(hash_algo_name, HASH_ALGO__LAST,
 =09=09=09 sinfo->sig->hash_algo);
--=20
2.51.2


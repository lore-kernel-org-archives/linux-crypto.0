Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820643;
	b=ryGeETQBMoZFzgR1G7sDrZnwtC6mCZmGsN+ZYeakdJHk8+NxKTVAseMqtW/tZTTlFUaA
	 alwpkWIOSOwd29CNaRSxOg3QiJfydz9d0a22wc4gIYO+NiFOO6ZGTT+5PWFaaWP+FXlsZ
	 fW2ELpNvXZ3R1ODjJd40hoEAEhIenlWwuQ55U3Mc3JHqi3ls4dsNnIP9WStaGzXMAGi1E
	 GTd1pAcWV1DOWSfRKgCPxbUpPNFqk3gY2U1kAoESUxFpxoepGMtiQ/ZtSZ6Wk8LJYQI0k
	 yD8jG+QoNE+mmdPaljFepgUndPB4uHayoc88A9l6zysXvW3X10yudq90ct2JtXT5N8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820643;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GYbhfVi0KOi/PJn+W5bh3B49RlF481XUdrDaVeHM6UU=;
	b=Je7bp3sUMScbrLsZK4exYF2T5Do8A303vmxDh4sMEL/AE9GqYHLdsRreMazrmMCwL68U
	 4fEr8DdsoOTloCtCt+rupbRV7aWWjO/PBLwiEys/I64dUve5kptFsukIJ3Sm3gRukB+T3
	 nO2TM8Xx8bIRc/OamEnPMr9CXT+7omih0iubGx2V37Tx9ZKQ878D9zuHfBE80xH52cxTU
	 N//nFz//XxkTMOcZz3ogKCndNiBfMpecTncVA0fpYPfsohdvFTfnApBeU01Fv12KLGswp
	 QaPt//YdvmG82Qj1f0+tzjCdbiAlT/p0vePjgSznHztbthUaFdA6mOsInd4HYn7OnWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=abtQhksp;
	arc=none smtp.remote-ip=79.135.106.31
Received: from mail-10631.protonmail.ch (mail-10631.protonmail.ch [79.135.106.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39699606A31F
	for <linux-crypto@vger.kernel.org>; Fri,  1 Jan 2027 16:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39699606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=abtQhksp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798820641; x=1799079841;
	bh=GYbhfVi0KOi/PJn+W5bh3B49RlF481XUdrDaVeHM6UU=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=abtQhkspbohjKeBpDbOjnLwdBiAXcOD7CIJee5ZpI07NP9gR23mTrLlBmITMPzkkN
	 3wCRUgPXk3D/BS4lxT7xBdBrkdbRIP+JBgB0aiuJv78lfgi8c1cpv2hVjI/XnAbDIf
	 sWc8PmAfGnxUdxsH/taU0/KQStF96m2vBsUIfuaqm5cxYsVNrAC2GAQHCgZOuR7rmI
	 teKZMMUzX7EJdlQW9/kIpL6Gm/osxMn31BKpC3jxmGmSM1HoOUuumA+8WLSYCwTNkn
	 YCdYHb2qSyrG+riIeUDv5RLeEn8wA0k9FN7FASjgplojIVBdcqhE23+CbYmQGoA8xA
	 MRquZsv279v6g==
Date: Fri, 01 Jan 2027 16:23:55 +0000
To: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ryan Prinz <rc4d5a@protonmail.com>, Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, Gabriel Rondon <grondon@gmail.com>
Subject: [PATCH v5 1/2] pkcs7: Fix digest export for ML-DSA signatures
Message-ID: <20270101162336.93537-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: ec3361be8e177978c4a0db15f745a1038d47cc2c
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
Tested-by: Gabriel Rondon <grondon@gmail.com>
---
v5:
 - Added Gabriel Rondon's Tested-by tag: he independently tested this
   patch with detached ML-DSA-44 messages (OpenSSL 4.1), with and
   without authenticatedAttrs, and with ECDSA P-256 (unaffected, as
   expected since the fix only changes behavior for signature
   algorithms that digest the data directly).
 - Independently re-ran my own verification against the current tree
   as well, separately from Gabriel's testing.

v4:
 - Resending unchanged together with a reworked patch 2/2.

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


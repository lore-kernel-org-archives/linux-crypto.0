Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122273;
	b=i96VNaDlfsNMnv0xVEcpnDzSlovLeQRI33+Khd6TUK8Dhx6Ptn9/0swK56eFI+q2g+MK
	 FtXy/8CuydlJToVX6c/rmLRJRKKRAZWoyUFH9WUs86YCIRhPoRAGlG0377IVOGni4HUxu
	 HEbk2QnaamvgEXAyB2sxeDt6CFTRvGy0VsNB+XlPeBBV1yeAabre/NjLAusx8vodNma5w
	 IRpHG8EGfK4lAdhy1P1mLZzszKF0RaIrZ7R/UWtDk2RwpztcT+iqbfrHcGbpoYhA5gh95
	 owIElWP1vK2FjkzsH669CWCOhANq9PWgJV1FfZjSuIv017D8nmDm1d0b4gDlWp2ovVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122273;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=aNql7O4t+ec6NhBSFFdux3/gzCovR8ckc5IIs4l7eqc=;
	b=xKTb9YGBSOxLy6GG48+Nqsa6XX5o088fBtqwahl9Ktu40AJq3L0udoK/dNgz0J3UJd5t
	 N02aGbJTdu2ypSEmYroedDlW97U3i7dIzZfrV/2gWWazNZtg9XUqbqKh/PFMPjsVAVJ9O
	 eAt4IO56FiyewBBLywPJOh70tCAbGRfGsxPDPyWky/Brt8/fQGOOCaQ8o3b9jR8ZBMP9U
	 wZw8C4IdaU9bboTDQm3Xyx6f50tei/gzP6oSlTwjTm+quHiF2U4voXGO6z13yt/KqEu1b
	 nUVaPIR49DZjMy8QnF71V8yOK8Y/b3no3psgO3Hpc/ZSZSSXfbdoZ7AmzzN+yZfHdVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=QVrLow0K;
	arc=none smtp.remote-ip=185.70.43.16
Received: from mail-4316.protonmail.ch (mail-4316.protonmail.ch [185.70.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF3E606A31A;
	Thu, 24 Dec 2026 14:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF3E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=QVrLow0K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798122270; x=1798381470;
	bh=aNql7O4t+ec6NhBSFFdux3/gzCovR8ckc5IIs4l7eqc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=QVrLow0KxPgONARDm28fIE/WVKXhyOURdahh8I5f1KXN4oJyTKxLMEWnqgRnSoe3+
	 UgeUgGsJYcYt8vzmGPuiEp0pAgFXZJrd1OfnhzF+atQhJxOJs/P/NLZWC2fcE0Czki
	 5/FUGgIeItmJ5L6DDDBwo863vWkklEx4ypcmc4wSln/FHdmmh+JovcGTLbfw5A9OT5
	 U3W+LC6OjXGKRWSQHOStlPHLfAreckEjaoNfbFXykapTUYy+QDTuR7+1s36305H/C1
	 HAVBZ/L7JNQgLa02WMv1IG6otisOyXaHHrVUXwxElGvppvbsNHl2NM6Wm4MnT1RoIb
	 axz020kNKO9Qg==
Date: Thu, 24 Dec 2026 14:24:26 +0000
To: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ryan Prinz <rc4d5a@protonmail.com>, Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 1/2] pkcs7: Fix digest export for ML-DSA signatures
Message-ID: <20261224142355.3088919-2-rc4d5a@protonmail.com>
In-Reply-To: <20261224142355.3088919-1-rc4d5a@protonmail.com>
References: <20261224142355.3088919-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: c4b41a02f86f2eaa2e6edbb094434776d5ee7d47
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


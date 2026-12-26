Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291753;
	b=TQ6HNL/JvF/i8LmLPEygwEdvlWvOt7JKKA8ITJF12hMRJ7uCvmBSEIBK8ObxG2I/N1j0
	 4KHEH0MYU+Eu6saarpnXpQIElIyaUwsabZXmVS79shwiJKJO4wMgON4OqCNjQzuJKv02n
	 Lu7UB+0gCl32ZssK1uDDOOxloh+HZDlUwucHxmCaAv8oUU3usM8n7lpUkDLcjSpqRreqZ
	 ikhnmwzPWJYMbXZNY7KjliMBlD7WVvrF2upiLmC9CFavboqqkbFayjN6pAaLjEiD217ok
	 UbTgqe2Bnv590m3RG5dKOsi6se5vJRikJUK2qil7hi9XL0yRfxb1vC0NRuX6/Yai9Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291753;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B6Fj5ovf2WTUzWnqM2ZoAnbJV2H/ci7smo9XmV88vm0=;
	b=v/3t0lieeweQk367rb9SZApQI9mXd02bU9MPfV7yTvHk41tTLJ5/+4n1vULP6eEVxZfP
	 JFmT7vzQMehq8ru7EhSrtwHEl7PKlnoAfhCAlZ2U839WOuYOXOn1DsTgv/lX0mt6azNL9
	 Xv9lHjV5Zn35wZHJiZzilxoauObfwGbUfNrTflvLf9zjvffT4ljnDnI2aeUJ0VN/D/9c5
	 aHJap5bRuFTTTrR85TYe9lBdUIFs7Aw2cMAyroPhzqJ+jOHrZeSTBC8he+nUpyg6VXSpb
	 cTbaNjt6TQZ5akSEhD5qkkVFC3TkD08+xZg5bNLkRFInFDcopp9Z3z2Zgf0Tley7MLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=YDuA7YHe;
	arc=none smtp.remote-ip=185.70.43.16
Received: from mail-4316.protonmail.ch (mail-4316.protonmail.ch [185.70.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2606D606A31F
	for <linux-crypto@vger.kernel.org>; Sat, 26 Dec 2026 13:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2606D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=YDuA7YHe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798291750; x=1798550950;
	bh=B6Fj5ovf2WTUzWnqM2ZoAnbJV2H/ci7smo9XmV88vm0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=YDuA7YHeaMvmsk0Lal1tso9bmk8fVDc4mP3izPAM71jaZbdu4I6BLiPH4DIEcq//W
	 Xrxwt/Kkr4l5H6dM74mzVjyBTM2Rv4Q0jp6MN8DXJvlsFlxkpiBmSVhmx4FcprlmDb
	 KBlrDOP2YyEUQBLhyFlnnpvt5QyNvw7yB+v8+DZHxqMKmGz1lUxi4P1xbWLKPWtUV1
	 VlFjmfYDKJdLTf7vmh7Rh5yi/mJ0Uke2yoaov8rLyd1n/QR6PMJAtihkMrV3r9S/3C
	 Cj1ACPN0F7QbD0hid75juGImz9WN0+JXfRBCs1UR4+p43G71kQ5uJb/9jZ2Lz8nSVg
	 ae1LTrDVHL45g==
Date: Sat, 26 Dec 2026 13:28:55 +0000
To: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, Ignat Korchagin <ignat@linux.win>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ryan Prinz <rc4d5a@protonmail.com>, Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4 1/2] pkcs7: Fix digest export for ML-DSA signatures
Message-ID: <20261226132834.3387637-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: ff7da95bdbfd36e73d1bbb64ce54e54a56ee1ee9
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


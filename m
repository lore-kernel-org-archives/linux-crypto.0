Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954707;
	b=FSCjKSDyovMQL7uhE5CEKqyafkVI3osNZTtsDd3t5K+lu6mI2JqJto7xUAsBGKas6+Gd
	 Q/U/DuDtj1DUsy3mzraAo5qdLbrRYl0EyM3EbJfJsrDaDIuGSwb8/DCVQUQic2E2JzOzb
	 DXiD+cqhdveIa6e0ALdYUDFhjHHimLKv0sktBVtn1byWLDRcwG3qnIsQVNWaCqgFM1dEM
	 AE7Vh9IISAU2MiN5Cw0iiX9RjXKRQO28U4r2eTqNyEhoFc/2DMJF/ujeuOlTbYjrjMT3O
	 6/Belol/FDHbSjvfBdIVYstHzRwMrOTPUu0M/HgBuNQYdEUQCZMV9ViMN9bl6UYPimw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954707;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Mime-Version:Content-Type:
	 Date:Message-Id:Subject:Cc:From:To:References:In-Reply-To:
	 X-Scanned-By;
	bh=AgWpUW2G8G8zSWrKauSiz4q0fsdUKUUpDTLoqL09vik=;
	b=lDKtU+Jrb7TpAPmMw5m+Zh/UQqBSpchrCNf+UOyZdXmpQFHFBwAEXzI8mH05nEybKGsf
	 c3dx8vP7eJIfSdnHUpBSCh6iTtJ49kFmpn1f9TFV1Okm5q0M/aNEKFVf4E4wTgJfkRvNm
	 GEYPPqmx0m5yBwCHh5ZtNOl0322D29ioWBhPJaNgjpPOM82RtoDIiMnMgdsQgCD8+0g8G
	 H27bQRBXOxlBY10giDmOaiL0Yo3SlHUPV7Ioy/QC9pJcW+dguWFxx3YLS/SS3lFVp3tGy
	 67rVF6poE6lbgKfjdUzcrt8Bq579pHQnOU2TPT9Mip2qAnPd+y0LlEbyburIpVHUQyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UTYa4DUS;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B07606A330
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 02:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25B07606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UTYa4DUS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796954705;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=AgWpUW2G8G8zSWrKauSiz4q0fsdUKUUpDTLoqL09vik=;
	b=UTYa4DUSD+p7wDa/ohyhpY78jlOWO4yK+CnlowWnWBWgOJQu+cNaE3SZiEB+7iewxGwbub
	bZmd8rVCejJ14q450JpneHczJZP5WMB0r7xLyhBmHfiMGoCmPpkm+cVMmmXacdmzYcSV3s
	GTBf4gidl/EsStnQMx9CK1MdoydPD5M=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-563-C_6o5J4bPaK0qU03NiBSbA-1; Fri,
 11 Dec 2026 02:05:01 +0000
X-MC-Unique: C_6o5J4bPaK0qU03NiBSbA-1
X-Mimecast-MFC-AGG-ID: C_6o5J4bPaK0qU03NiBSbA_1796954699
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1C9F6195608C;
	Fri, 11 Dec 2026 02:04:59 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 4BE2F195608B;
	Fri, 11 Dec 2026 02:04:58 +0000 (UTC)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=8a133ddc45c1df5b7ee6a032907e3c8b8cc2e81a52cd23aa747146569625;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Thu, 10 Dec 2026 23:04:56 -0300
Message-Id: <DNHJ9ZEFT1A4.3OT9VBO2SF8HC@redhat.com>
Subject: Re: [RFC PATCH 2/8] pkcs7: return the content digest from
 pkcs7_get_digest()
Cc: <linux-integrity@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <keyrings@vger.kernel.org>, <roberto.sassu@huawei.com>,
 <dhowells@redhat.com>, <bauerman@linux.ibm.com>, <stable@vger.kernel.org>,
 <linux-crypto@vger.kernel.org>
From: "Bruno Meneguele" <bmeneg@redhat.com>
To: "Eric Biggers" <ebiggers@kernel.org>, "Mimi Zohar" <zohar@linux.ibm.com>
References: <20261127025912.1383750-1-bmeneg@redhat.com>
 <20261127025912.1383750-3-bmeneg@redhat.com>
 <109e508c5f422be4bcfe976b305ba8bb04ce081c.camel@linux.ibm.com>
 <20261209051004.GF2380@sol>
In-Reply-To: <20261209051004.GF2380@sol>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

--8a133ddc45c1df5b7ee6a032907e3c8b8cc2e81a52cd23aa747146569625
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8; format=Flowed

On Wed Dec 9, 2026 at 2:10 AM -03, Eric Biggers wrote:
> On Mon, Dec 07, 2026 at 10:02:20AM -0500, Mimi Zohar wrote:
>> [Cc: Eric Biggers, linux-crypto@vger.kernel.org]
>>
>> On Thu, 2026-11-26 at 23:59 -0300, Bruno Meneguele wrote:
>> > When generating an appended module signature with authenticated attrib=
utes,
>> > allowed only for ML-DSA with OpenSSL v3.x, pkcs7_digest() stores the f=
ile
>> > content digest in sig->m and then check it against the messageDigest
>> > attribute, later on it overwrites sig->m with a copy of the whole
>> > attributes set, setting sig->m_size to its length and returning it to =
the
>> > caller.
>> >
>> > As consequence, a caller like IMA always fails on its binary blacklist
>> > check because it's, possibly, comparing a file digest (blacklisted dig=
est)
>> > against the authenticated attributes data (computed and stored at sig-=
>m).
>> > On such case, return the messageDigest attribute instead.
>> >
>> > Fixes: f3eccecd782d ("pkcs7: Allow the signing algo to do whatever dig=
estion it wants itself")
>> > Cc: stable@vger.kernel.org
>> > Signed-off-by: Bruno Meneguele <bmeneg@redhat.com>
>>
>> Thanks, Bruno.  This is the right fix.  It parallels IMA sigv3, where th=
e
>> signature covers a structure containing the hash algorithm and the file =
data
>> hash, and IMA includes that hash in the measurement list.  Here the sign=
ature
>> covers the authenticated attributes, and messageDigest, with sig->hash_a=
lgo, is
>> the file data hash.  It belongs in the d-modsig template field, not only=
 in the
>> blacklist check.  More on that in 5/8.
>>
>> Nits: "check" -> "checks", "As consequence" -> "As a consequence".  Also=
, sign-
>> file only generates authenticated attributes for ML-DSA with OpenSSL < 4=
, but
>> pkcs7_digest()'s handling of them isn't ML-DSA specific, so a short word=
ing
>> change would avoid confusion.
>>
>> This leaves pure ML-DSA, without authenticated attributes.  The signatur=
e is
>> over the file data itself, so the PKCS#7 message contains no file data h=
ash, and
>> the parser sets hash_algo to "none".  As a result pkcs7_get_digest() has=
 no
>> digest to return, which IMA needs for both the blacklist check and the d=
-modsig
>> template field.
>>
>> > ---
>> >  crypto/asymmetric_keys/pkcs7_verify.c | 15 +++++++++++----
>> >  1 file changed, 11 insertions(+), 4 deletions(-)
>> >
>> > diff --git a/crypto/asymmetric_keys/pkcs7_verify.c b/crypto/asymmetric=
_keys/pkcs7_verify.c
>> > index 356570b6d6aa..db3f6d080ccf 100644
>> > --- a/crypto/asymmetric_keys/pkcs7_verify.c
>> > +++ b/crypto/asymmetric_keys/pkcs7_verify.c
>> > @@ -155,15 +155,22 @@ int pkcs7_get_digest(struct pkcs7_message *pkcs7=
, const u8 **buf, u32 *len,
>> >  	ret =3D pkcs7_digest(pkcs7, sinfo);
>> >  	if (ret)
>> >  		return ret;
>> > -	if (!sinfo->sig->m_free) {
>> > +
>> > +	/* 'm' holds the digest or a copy of authattr, if the algorithm sign=
s
>> > +	 * the data directly.
>> > +	 */
>>
>> This comment is confusing.  When there are authenticated attributes, sig=
->m no
>> longer holds the file data hash, but the signed attributes. The file dat=
a hash
>> is the messageDigest attribute, which is why it's returned directly.
>>
>> Please update the comment.
>>
>> > +	if (sinfo->authattrs) {
>> > +		*buf =3D sinfo->msgdigest;
>> > +		*len =3D sinfo->msgdigest_len;
>> > +	} else if (sinfo->sig->m_free) {
>> > +		*buf =3D sinfo->sig->m;
>> > +		*len =3D sinfo->sig->m_size;
>> > +	} else {
>> >  		pr_notice_once("%s: No digest available\n", __func__);
>> >  		return -EINVAL; /* TODO: MLDSA doesn't necessarily calculate an
>> >  				 * intermediate digest. */
>>
>> Eric, David: could you explain what this TODO is intended to address?
>>
>> >  	}
>> >
>> > -	*buf =3D sinfo->sig->m;
>> > -	*len =3D sinfo->sig->m_size;
>> > -
>> >  	i =3D match_string(hash_algo_name, HASH_ALGO__LAST,
>> >  			 sinfo->sig->hash_algo);
>> >  	if (i >=3D 0)
>>
>
> I've been telling people not to implement or use PKCS#7, which is an
> unnecessary layer of complexity on top of the actual signature
> verification.  Then it gets done anyway, it causes problems, and the
> questions/issues go to me.  So it's a little frustrating.  Most of the
> problems this patchset is fighting are self-inflicted by PKCS#7.
>
> Anyway, it looks like the (previously undocumented) function
> pkcs7_get_digest() is intended to return a digest of the signed content
> using the digest algorithm the signer used.  Only IMA uses it.
>
> But that concept is ill-formed for modern algorithms like pure ML-DSA
> whose interface simply takes an arbitrary-length message directly.
>
> So, that is presumably what that TODO was trying to say and what the
> -EINVAL was for.  I don't know why it was phrased as a TODO.
>
> Can we take a step back and consider why IMA even wants to get these
> digests in the first place?
>
> The first use case seems to be the blacklist check.  That's broken: the
> algorithm used needs to match the one that the blacklist uses (e.g.
> SHA-256 for UEFI dbx/MokListXRT), otherwise the blacklist doesn't work.
>
> So for the blacklist, IMA should just hash the stripped data itself
> using the algorithm the blacklist uses, rather than relying on whatever
> algorithm the signer chose (or none at all for pure ML-DSA).
>

You're right, it's indeed broken for the example you gave.  However, checki=
ng
only SHA-256 would stop matching other 'bin:' entries: the blacklist keyrin=
g
doesn't record which algorithm an entry uses, and users can still use other
algorithms through CONFIG_SYSTEM_BLACKLIST_HASH_LIST at build time, or thro=
ugh
keyctl with CONFIG_SYSTEM_BLACKLIST_AUTH_UPDATE.

What about having IMA hash the stripped data itself and check:

1. SHA-256, always, matching dbx/MokListXRT. This also covers pure
   ML-DSA signers, which have no content digest.
2. The digest with each signer's hash algorithm, to keep existing
   non-SHA-256 entries working.

> The only other use case seems to be putting a d-modsig entry in the
> measurement list so a remote verifier can validate modsig without having
> the file.
>
> With pure ML-DSA (without authattrs), that fundamentally isn't possible
> from a content hash, since ML-DSA signs the raw message directly via mu
> =3D SHAKE256(tr || M'), where tr depends on the signer's public key (whic=
h
> the kernel might not have at measurement time).
>
> If remote verification of ML-DSA appended signatures from the
> measurement list is needed, the signature has to cover a small structure
> containing a content hash (i.e. authattrs / signedAttrs, or IMA sigv3).
>
> Otherwise, you should just decide which hash algorithm you want in the
> measurement list and compute it directly in IMA (or leave the d-modsig
> entry empty for pure ML-DSA rather than inventing "mldsa65:").
>

I considered leaving it empty too, but I opted to make it more explicit.  S=
ince the
algorithm can already be taken from 'modsig' I would be fine removing it in=
 v2,
while leaving the calculated value with signer's digestAlgorithm for ML-DSA=
 w/
authAttrs.

I think that changing what signature covers demands a broader discussion, l=
ike
dropping PKCS#7 would.  The most direct option would be to relax the curren=
t
authAttrs rejection for module signatures and use it as the signature conte=
nt
structure, as the ML-DSA waiver already does today.  It would also apply to
classical algs.

> Also, even for legacy hash-based signers where d-modsig needs to match
> the signer's hash algorithm, IMA should just retrieve the hash algorithm
> (if any) from PKCS#7 and compute the hash itself, instead of assuming a
> hash can be extracted as a side effect of signature verification.
>
> Then pkcs7_get_digest() could just be deleted.  IMA is its only user.
>

Decoupling signers data from IMA would indeed simplify and avoid these shar=
ed
state bugs I'm fixing in both patches 1/8 and 2/8.


--
Bruno Meneguele
PGP Key: http://bmeneg.com/pubkey.txt


--8a133ddc45c1df5b7ee6a032907e3c8b8cc2e81a52cd23aa747146569625
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQFGBAABCgAwFiEEdWo6nTbnZdbDmXutYdRkFR+RokMFAmsbWkgSHGJtZW5lZ0By
ZWRoYXQuY29tAAoJEGHUZBUfkaJD1fwIAODPkV172LElHH9EuxAWVqm+oISJ9N/b
Pz8aR2Ce0Qy3LbvcLAAj3lgqX7ScYtO7PaAnDJ1zj3oiV3ZOq8nG+L4qX/iLd0Ff
O333ZuU0v0SavOHOuqylLgV1fEDFBMpT7oiouRDg7o/7ZoqZeJ5RkNuizY+DnXhD
97VvKTJMI61n3Ab6CJMMkpwCVRXi+Tg3t/0KT+3UGN4L2IHWTU8yVDMZcA/JnCsL
rA6Guwx/7Wdsh7JzDdreBp+KPBZ5fJk+tEJ8130DnjkpWEBdbYLQh9X/y78i5u2T
ZrS+92V89n8Flw2MBkBdXirmSCEr87ihhzrO6g8DIt2fZYhyrOWBMbM=
=MjPN
-----END PGP SIGNATURE-----

--8a133ddc45c1df5b7ee6a032907e3c8b8cc2e81a52cd23aa747146569625--


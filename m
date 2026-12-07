Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670924;
	b=Icl37mWt8vIUYPjwwuLrIIz9vwgVf6FAtrWfIyikHtpnyWL8861dLEndQ7icGntrK3tj
	 Zxl/DxAc3iJ+Kv5CdQK/ieMm4CEXMES5HciK3cEnCuUUAF0ioVkGwIsy5Q8kbtkQJA/Bi
	 hdVkbqXhgLmU3JxynFCF6NOv6WDW7OXurTft63ls6U8+QCG7b39FCDKXYbJFKikXopxW8
	 MNtKNA2XHnw7CQAmRyiglnsNGrN5r5k1FLqdtW1iqWqok3mtoVGeahXaGYhGZAosXU+VC
	 gUK4tF29KSoTrw/0HdpCDkzh6gEZQQOe2DdImjIXqKaIo5F0cKWLsid8I8RZUjACK7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670924;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Mime-Version:Content-Type:
	 Date:Message-Id:From:To:Subject:Cc:References:In-Reply-To:
	 X-Scanned-By;
	bh=s7cXZyTzrE5UbfxPn8dGB9tEmtWxGzt/mL/z/vNPHP8=;
	b=UUYMAbBVnioUd5ojxLyI80jD3pc3oGlh3V+w0NMTOb04KvlhKCq/O576vph98P33lTPj
	 Rjkw1o6Hnj6r6j5lqfoRnaRX9cMOfKx9WfYGc1uknRu4Ms2+MD1AW23uVwd/95qVK/vOC
	 BFoXUowY4PLcneJR4bz2vMI3sfu7x6XpGhXxtOPiyzAgKiwg4x5RKLNxamLo/Hp3oaDZ8
	 w+GtydD4CpKrJVfy649D+bRGleLX7qGGfjIqcE+X2ujLUwodS/s2CGT6uElxnGQbd3fZj
	 DsuEvTDzWU2tyzUYS9qkuWz6JAP2Q/35VEkU3lDQzbwKzEbTcWJrNwNCb4OEvjG7KPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gTjuwadu;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7DC606A33B
	for <linux-crypto@vger.kernel.org>; Mon,  7 Dec 2026 19:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C7DC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gTjuwadu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796670923;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=s7cXZyTzrE5UbfxPn8dGB9tEmtWxGzt/mL/z/vNPHP8=;
	b=gTjuwadui2OTwFTP/0z7JzlRiqyCoj7Esa+WSt5OKvcf871mpA68eKMYuQuuIpC4lZrjlr
	5Q8KiihC874L+9GujxOlnqUwP/lJSbdsdLM+OF1MzBGpDM1O6MkkM1aesjxKWoUp3+Kq8r
	IruY0Jnjhq9+xBWPX1vfuk9ndbSBaVs=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-494-rc64_aA2PG2mbCfFPBGXYw-1; Mon,
 7 Dec 2026 19:15:17 +0000
X-MC-Unique: rc64_aA2PG2mbCfFPBGXYw-1
X-Mimecast-MFC-AGG-ID: rc64_aA2PG2mbCfFPBGXYw_1796670915
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 35C63195398E;
	Mon,  7 Dec 2026 19:15:15 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 6B4E6300039F;
	Mon,  7 Dec 2026 19:15:14 +0000 (UTC)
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
 boundary=c734bac70aac591bcec182469ff9b6da20a7c9715a5f5b1af48cc851b998;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 07 Dec 2026 16:15:12 -0300
Message-Id: <DNEQOMVKHU9J.37F7A8L1H5C5M@redhat.com>
From: "Bruno Meneguele" <bmeneg@redhat.com>
To: "Mimi Zohar" <zohar@linux.ibm.com>, <linux-integrity@vger.kernel.org>
Subject: Re: [RFC PATCH 2/8] pkcs7: return the content digest from
 pkcs7_get_digest()
Cc: <linux-kernel@vger.kernel.org>, <keyrings@vger.kernel.org>,
 <roberto.sassu@huawei.com>, <dhowells@redhat.com>, "Eric Biggers"
 <ebiggers@kernel.org>, <bauerman@linux.ibm.com>, <stable@vger.kernel.org>,
 <linux-crypto@vger.kernel.org>
References: <20261127025912.1383750-1-bmeneg@redhat.com>
 <20261127025912.1383750-3-bmeneg@redhat.com>
 <109e508c5f422be4bcfe976b305ba8bb04ce081c.camel@linux.ibm.com>
In-Reply-To: <109e508c5f422be4bcfe976b305ba8bb04ce081c.camel@linux.ibm.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

--c734bac70aac591bcec182469ff9b6da20a7c9715a5f5b1af48cc851b998
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8; format=Flowed

On Mon Dec 7, 2026 at 12:02 PM -03, Mimi Zohar wrote:
> [Cc: Eric Biggers, linux-crypto@vger.kernel.org]
>
> On Thu, 2026-11-26 at 23:59 -0300, Bruno Meneguele wrote:
>> When generating an appended module signature with authenticated attribut=
es,
>> allowed only for ML-DSA with OpenSSL v3.x, pkcs7_digest() stores the fil=
e
>> content digest in sig->m and then check it against the messageDigest
>> attribute, later on it overwrites sig->m with a copy of the whole
>> attributes set, setting sig->m_size to its length and returning it to th=
e
>> caller.
>>
>> As consequence, a caller like IMA always fails on its binary blacklist
>> check because it's, possibly, comparing a file digest (blacklisted diges=
t)
>> against the authenticated attributes data (computed and stored at sig->m=
).
>> On such case, return the messageDigest attribute instead.
>>
>> Fixes: f3eccecd782d ("pkcs7: Allow the signing algo to do whatever diges=
tion it wants itself")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Bruno Meneguele <bmeneg@redhat.com>
>
> Thanks, Bruno.  This is the right fix.  It parallels IMA sigv3, where the
> signature covers a structure containing the hash algorithm and the file d=
ata
> hash, and IMA includes that hash in the measurement list.  Here the signa=
ture
> covers the authenticated attributes, and messageDigest, with sig->hash_al=
go, is
> the file data hash.  It belongs in the d-modsig template field, not only =
in the
> blacklist check.  More on that in 5/8.
>
> Nits: "check" -> "checks", "As consequence" -> "As a consequence".  Also,=
 sign-
> file only generates authenticated attributes for ML-DSA with OpenSSL < 4,=
 but
> pkcs7_digest()'s handling of them isn't ML-DSA specific, so a short wordi=
ng
> change would avoid confusion.
>
> This leaves pure ML-DSA, without authenticated attributes.  The signature=
 is
> over the file data itself, so the PKCS#7 message contains no file data ha=
sh, and
> the parser sets hash_algo to "none".  As a result pkcs7_get_digest() has =
no
> digest to return, which IMA needs for both the blacklist check and the d-=
modsig
> template field.
>

I'm going to update the description to include the additional context.

>> ---
>>  crypto/asymmetric_keys/pkcs7_verify.c | 15 +++++++++++----
>>  1 file changed, 11 insertions(+), 4 deletions(-)
>>
>> diff --git a/crypto/asymmetric_keys/pkcs7_verify.c b/crypto/asymmetric_k=
eys/pkcs7_verify.c
>> index 356570b6d6aa..db3f6d080ccf 100644
>> --- a/crypto/asymmetric_keys/pkcs7_verify.c
>> +++ b/crypto/asymmetric_keys/pkcs7_verify.c
>> @@ -155,15 +155,22 @@ int pkcs7_get_digest(struct pkcs7_message *pkcs7, =
const u8 **buf, u32 *len,
>>  	ret =3D pkcs7_digest(pkcs7, sinfo);
>>  	if (ret)
>>  		return ret;
>> -	if (!sinfo->sig->m_free) {
>> +
>> +	/* 'm' holds the digest or a copy of authattr, if the algorithm signs
>> +	 * the data directly.
>> +	 */
>
> This comment is confusing.  When there are authenticated attributes, sig-=
>m no
> longer holds the file data hash, but the signed attributes. The file data=
 hash
> is the messageDigest attribute, which is why it's returned directly.
>
> Please update the comment.
>

Sure.

>> +	if (sinfo->authattrs) {
>> +		*buf =3D sinfo->msgdigest;
>> +		*len =3D sinfo->msgdigest_len;
>> +	} else if (sinfo->sig->m_free) {
>> +		*buf =3D sinfo->sig->m;
>> +		*len =3D sinfo->sig->m_size;
>> +	} else {
>>  		pr_notice_once("%s: No digest available\n", __func__);
>>  		return -EINVAL; /* TODO: MLDSA doesn't necessarily calculate an
>>  				 * intermediate digest. */
>
> Eric, David: could you explain what this TODO is intended to address?
>
>>  	}
>>
>> -	*buf =3D sinfo->sig->m;
>> -	*len =3D sinfo->sig->m_size;
>> -
>>  	i =3D match_string(hash_algo_name, HASH_ALGO__LAST,
>>  			 sinfo->sig->hash_algo);
>>  	if (i >=3D 0)
>
> thanks,
>
> Mimi





--
Bruno Meneguele
PGP Key: http://bmeneg.com/pubkey.txt


--c734bac70aac591bcec182469ff9b6da20a7c9715a5f5b1af48cc851b998
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQFGBAABCgAwFiEEdWo6nTbnZdbDmXutYdRkFR+RokMFAmsXBcASHGJtZW5lZ0By
ZWRoYXQuY29tAAoJEGHUZBUfkaJDQS4IALCTBj3hyQFGug/Vn1RWrnfAS0DI/hP1
Lcih6bkPklm5JhPIcKDfLmu4sVq/di5dteJUvW6Ihi6GefANtFY1xgi5DUWJjn/J
gziOO9oTg06Z1r2FrdW1mIKyxz0UikkkDIcjmZsfejb2GFveIGTYp7+DjKMsaSZ+
ev9RepRydKE4UM2edwLr+Sazf0bA/ZhD5+eootKgd2Mk5DFyeObDnMr9DJimmktQ
iUxJv+VjmrkM2jJ7fnQrIIuyfX/d2jN0S10HUj1G2f6ebBfCkbT56mfY0CKUmlbJ
lEqllLcgTKXxslcPOxRaeR4EqX14A7lw2e4KINbcZMnStwDcxjF7vC4=
=I9VU
-----END PGP SIGNATURE-----

--c734bac70aac591bcec182469ff9b6da20a7c9715a5f5b1af48cc851b998--


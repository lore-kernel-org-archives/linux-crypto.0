Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793006;
	b=pywb+nW4MZuQq7/NXmKXv/bDmzFY6cXCdNyoVGRXECg9/MDDITdLOKdWnJsy3yC2LCxu
	 OT2IRfTnWmkC66nF71b1htfmXw/SdXncg2vWA0qZtQps8l/XeUdodf7Byq5xaaRnpW8yJ
	 ZyESYDuIqXR7P2FqA+AFaNC2ceKf8btzGqqpvTzVSnGtiCTsYN6qsLAWHBLEGQEgZkyna
	 gMP4k8z48QRy4arHbbS7Udwwcl6i6Zd/DwUjEkD+ycib8rMXzz3eJEKF2pHamRuooxHAu
	 fxtqMKstX23PROSc9moUBi2f4n9JKp5XJPwb9wOks4gYns9as4vgucy7kEfuf8ll/aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793006;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uyZUWlTljdzBCoSn7HF9CM/3lCqXzTGtZSIa0AJL/r0=;
	b=UERzEx1vUNW+DRVi/CAjOQoeJGDxRwqaDt28rIO0aGAnir6TC4RyJKe9N8InyEXObHm/
	 7mR+/t2fnKXDEhtzZozJ+S0A3dLVHDOq7dlLBHRUKLZ1UVVowsQkDF63lAuO2X2GsQEMF
	 jYoXAqIQ1omFSAngbUpbc+HuY77G3eVLnTM76cvcDeN3oI3qW3tNlkDD2qNY5jdcnvgk/
	 XBYBJ8Xu609qbRP/py6WTcldA9yvBk9U1MaY8e9czH9Fw9p9bH903uDj7XkeOGd+kZ8Ik
	 +g39k3BtshS/qMnBwV1Kqog7cYcWy+MXkspJi+Pspdp3VwRsBbGAlAgYJ+2CaWh9Kww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rw7iRbif;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277EA606A320;
	Wed,  9 Dec 2026 05:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rw7iRbif
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3E9F1F00936;
	Wed,  9 Dec 2026 05:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793006;
	bh=uyZUWlTljdzBCoSn7HF9CM/3lCqXzTGtZSIa0AJL/r0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Rw7iRbifKRpvCDppw4LFDs/FOQoYv/eyEiwdWGNYhwMygQoNsz5LgZ5xHjJOlKloa
	 obP8fN6mq7MdEZGDXs++aGa84X4yOv36lgnFzYJZdM2SHbQ2s2Yk7grgejaRt8lOVS
	 SNRqhr4weprkGj1gBijlBytyVMykQ77dGdI/cJBGxoccQSb/R7fWcsxPm/uzZD30Vz
	 Q1/sjt/8nOxFbhpA2blIJgQiUAC9/XKFuabyxBAE4SD7eV2Ea22qJAutXNfRKZSxYE
	 grIlUJlP9vNeUGuwINsc2byyCTIVdign3AGqTQGkAAsj4zjPnOZNoAYpcUQgd7MHEg
	 U7DedUOAsOaIw==
Date: Tue, 8 Dec 2026 21:10:04 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Mimi Zohar <zohar@linux.ibm.com>
Cc: Bruno Meneguele <bmeneg@redhat.com>, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, keyrings@vger.kernel.org,
	roberto.sassu@huawei.com, dhowells@redhat.com,
	bauerman@linux.ibm.com, stable@vger.kernel.org,
	linux-crypto@vger.kernel.org
Subject: Re: [RFC PATCH 2/8] pkcs7: return the content digest from
 pkcs7_get_digest()
Message-ID: <20261209051004.GF2380@sol>
References: <20261127025912.1383750-1-bmeneg@redhat.com>
 <20261127025912.1383750-3-bmeneg@redhat.com>
 <109e508c5f422be4bcfe976b305ba8bb04ce081c.camel@linux.ibm.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <109e508c5f422be4bcfe976b305ba8bb04ce081c.camel@linux.ibm.com>

On Mon, Dec 07, 2026 at 10:02:20AM -0500, Mimi Zohar wrote:
> [Cc: Eric Biggers, linux-crypto@vger.kernel.org]
> 
> On Thu, 2026-11-26 at 23:59 -0300, Bruno Meneguele wrote:
> > When generating an appended module signature with authenticated attributes,
> > allowed only for ML-DSA with OpenSSL v3.x, pkcs7_digest() stores the file
> > content digest in sig->m and then check it against the messageDigest
> > attribute, later on it overwrites sig->m with a copy of the whole
> > attributes set, setting sig->m_size to its length and returning it to the
> > caller.
> > 
> > As consequence, a caller like IMA always fails on its binary blacklist
> > check because it's, possibly, comparing a file digest (blacklisted digest)
> > against the authenticated attributes data (computed and stored at sig->m).
> > On such case, return the messageDigest attribute instead.
> > 
> > Fixes: f3eccecd782d ("pkcs7: Allow the signing algo to do whatever digestion it wants itself")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Bruno Meneguele <bmeneg@redhat.com>
> 
> Thanks, Bruno.  This is the right fix.  It parallels IMA sigv3, where the
> signature covers a structure containing the hash algorithm and the file data
> hash, and IMA includes that hash in the measurement list.  Here the signature
> covers the authenticated attributes, and messageDigest, with sig->hash_algo, is
> the file data hash.  It belongs in the d-modsig template field, not only in the
> blacklist check.  More on that in 5/8.
> 
> Nits: "check" -> "checks", "As consequence" -> "As a consequence".  Also, sign-
> file only generates authenticated attributes for ML-DSA with OpenSSL < 4, but
> pkcs7_digest()'s handling of them isn't ML-DSA specific, so a short wording
> change would avoid confusion.
> 
> This leaves pure ML-DSA, without authenticated attributes.  The signature is
> over the file data itself, so the PKCS#7 message contains no file data hash, and
> the parser sets hash_algo to "none".  As a result pkcs7_get_digest() has no
> digest to return, which IMA needs for both the blacklist check and the d-modsig
> template field.
> 
> > ---
> >  crypto/asymmetric_keys/pkcs7_verify.c | 15 +++++++++++----
> >  1 file changed, 11 insertions(+), 4 deletions(-)
> > 
> > diff --git a/crypto/asymmetric_keys/pkcs7_verify.c b/crypto/asymmetric_keys/pkcs7_verify.c
> > index 356570b6d6aa..db3f6d080ccf 100644
> > --- a/crypto/asymmetric_keys/pkcs7_verify.c
> > +++ b/crypto/asymmetric_keys/pkcs7_verify.c
> > @@ -155,15 +155,22 @@ int pkcs7_get_digest(struct pkcs7_message *pkcs7, const u8 **buf, u32 *len,
> >  	ret = pkcs7_digest(pkcs7, sinfo);
> >  	if (ret)
> >  		return ret;
> > -	if (!sinfo->sig->m_free) {
> > +
> > +	/* 'm' holds the digest or a copy of authattr, if the algorithm signs
> > +	 * the data directly.
> > +	 */
> 
> This comment is confusing.  When there are authenticated attributes, sig->m no
> longer holds the file data hash, but the signed attributes. The file data hash
> is the messageDigest attribute, which is why it's returned directly.
> 
> Please update the comment.
> 
> > +	if (sinfo->authattrs) {
> > +		*buf = sinfo->msgdigest;
> > +		*len = sinfo->msgdigest_len;
> > +	} else if (sinfo->sig->m_free) {
> > +		*buf = sinfo->sig->m;
> > +		*len = sinfo->sig->m_size;
> > +	} else {
> >  		pr_notice_once("%s: No digest available\n", __func__);
> >  		return -EINVAL; /* TODO: MLDSA doesn't necessarily calculate an
> >  				 * intermediate digest. */
> 
> Eric, David: could you explain what this TODO is intended to address?
> 
> >  	}
> >  
> > -	*buf = sinfo->sig->m;
> > -	*len = sinfo->sig->m_size;
> > -
> >  	i = match_string(hash_algo_name, HASH_ALGO__LAST,
> >  			 sinfo->sig->hash_algo);
> >  	if (i >= 0)
> 

I've been telling people not to implement or use PKCS#7, which is an
unnecessary layer of complexity on top of the actual signature
verification.  Then it gets done anyway, it causes problems, and the
questions/issues go to me.  So it's a little frustrating.  Most of the
problems this patchset is fighting are self-inflicted by PKCS#7.

Anyway, it looks like the (previously undocumented) function
pkcs7_get_digest() is intended to return a digest of the signed content
using the digest algorithm the signer used.  Only IMA uses it.

But that concept is ill-formed for modern algorithms like pure ML-DSA
whose interface simply takes an arbitrary-length message directly.

So, that is presumably what that TODO was trying to say and what the
-EINVAL was for.  I don't know why it was phrased as a TODO.

Can we take a step back and consider why IMA even wants to get these
digests in the first place?

The first use case seems to be the blacklist check.  That's broken: the
algorithm used needs to match the one that the blacklist uses (e.g.
SHA-256 for UEFI dbx/MokListXRT), otherwise the blacklist doesn't work.

So for the blacklist, IMA should just hash the stripped data itself
using the algorithm the blacklist uses, rather than relying on whatever
algorithm the signer chose (or none at all for pure ML-DSA).

The only other use case seems to be putting a d-modsig entry in the
measurement list so a remote verifier can validate modsig without having
the file.

With pure ML-DSA (without authattrs), that fundamentally isn't possible
from a content hash, since ML-DSA signs the raw message directly via mu
= SHAKE256(tr || M'), where tr depends on the signer's public key (which
the kernel might not have at measurement time).

If remote verification of ML-DSA appended signatures from the
measurement list is needed, the signature has to cover a small structure
containing a content hash (i.e. authattrs / signedAttrs, or IMA sigv3).

Otherwise, you should just decide which hash algorithm you want in the
measurement list and compute it directly in IMA (or leave the d-modsig
entry empty for pure ML-DSA rather than inventing "mldsa65:").

Also, even for legacy hash-based signers where d-modsig needs to match
the signer's hash algorithm, IMA should just retrieve the hash algorithm
(if any) from PKCS#7 and compute the hash itself, instead of assuming a
hash can be extracted as a side effect of signature verification.

Then pkcs7_get_digest() could just be deleted.  IMA is its only user.

- Eric


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461624;
	b=vMPjzjmkbzKFqz5UytHWjPTGX7RZgJ/gK3bxexXplnYeKobmwG8pBSNC5qrWK0ZjupuJ
	 ThXewPFisFD0iI+/1KW5rSnuH/EWbF2RsgfyXgYqYDhICIadqU+ie1JjD6bchrTHZNtJx
	 Zc1CwmEl2iAIlzQeURrSmeLeaXcCtOhHc7U6GHG6NBKsHHDEWxRC+V+rY05VErhMEPz6Y
	 VD9reF9OqsJyxyve+K5KAJc9em8kqoEK4/zHT3yRUg2D2FWTusB37YVuTO9LvFAIgKgQE
	 tRsgxx4Oj3xrts6PSnHi4aTvoYkhc7PgwMXFgYEemuvId8v+PyTOyykQMGt62UYCSdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461624;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=v7YO3hbvvJ4z6jc8I9BAoEU5Io+QmySHXxYrsG2nka8=;
	b=Yo0raSXirl5jvO7kXBcxp2uZOwB1aB02q3CJ63lD2buVSajWP9icqIH8FqQjhaY8RSd/
	 8fiG96TuG7Dxql6tUrakWTxiC8mmRmO1WY/i34Srvohg6n+NrAq4d7ZHzyjfxqaNGyFzI
	 YWP1Mehzf8omGnNfCQb5MYXKiQ3V205mJb2nir4SBahYCaDJNtIUAV/IIDx0tjsS9g+5Q
	 ITMkyDt9qVjeTTccmp28dl5yIKthCO31ezeTk348zaUxwS4G/T1KiYYEcZDVWv6f2m6kZ
	 yJcU7lcMguW2dlT6ODcG4YWrc8xbdzzPKnuMRivrnaoXayWR8SOU5OMwrpYlZaw5iUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgoYC0tV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2DA6B606A322;
	Wed, 16 Dec 2026 22:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgoYC0tV
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 47BFD1F01562;
	Wed, 16 Dec 2026 22:53:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797461623;
	bh=v7YO3hbvvJ4z6jc8I9BAoEU5Io+QmySHXxYrsG2nka8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XgoYC0tVAvdoZF9aXGr6XanVyMvGFs+E+s9e5YxszDTAHHtiPQ15hwYBcqAW4mA+l
	 HaCxb2Rof1XwvW2OGNYYEdWOb7BpW33bQ1qX0Apb0cN+642QlM079YHFGMWeAXLCPT
	 VJj5w9KRFbCCCs+xTJqEyd2NASkZ0dzuFz+SPMu/reB8Zv4fRL4cuEqAxOS6QVsNKj
	 n1TsgqVVxTFwGMXVy+UkSd7NWBef9fN9hZzHNrQphlp4/svpjcSHvZaQMl3jrobIe/
	 CdeLndLwQ3jBja4yN/uUUDKVQyyAMJl94HARj+lPByp/JxTMcD1G69AJe3hFIRqCJI
	 SlKNumy8Gomzg==
Date: Thu, 17 Dec 2026 00:53:40 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>, David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	sigma star Kernel Team <upstream+dcp@sigma-star.at>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH v3 26/37] KEYS: trusted: Recognize optional TPMKey fields
Message-ID: <ayMWdEQhCqxNcHa1@kernel.org>
References: <20261216210111.2704474-1-jarkko@kernel.org>
 <20261216210111.2704474-27-jarkko@kernel.org>
 <sashiko-outbox-274039@kernel.org>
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
In-Reply-To: <sashiko-outbox-274039@kernel.org>

On Wed, Dec 16, 2026 at 09:55:35PM +0000, sashiko-bot@kernel.org wrote:
> > diff --git a/security/keys/trusted-keys/tpm2key.asn1 b/security/keys/trusted-keys/tpm2key.asn1
> > index f57f869ad6006..d15dfcf593a5e 100644
> > --- a/security/keys/trusted-keys/tpm2key.asn1
> > +++ b/security/keys/trusted-keys/tpm2key.asn1
> > @@ -5,7 +5,26 @@
> >  TPMKey ::= SEQUENCE {
> >  	type		OBJECT IDENTIFIER ({tpm2_key_type}),
> >  	emptyAuth	[0] EXPLICIT BOOLEAN OPTIONAL,
> > +	policy		[1] EXPLICIT TPMPolicySequence OPTIONAL,
> > +	secret		[2] EXPLICIT OCTET STRING OPTIONAL ({tpm2_key_secret}),
> > +	authPolicy	[3] EXPLICIT TPMAuthPolicySequence OPTIONAL,
> > +	description	[4] EXPLICIT UTF8String OPTIONAL,
> > +	rsaParent	[5] EXPLICIT BOOLEAN OPTIONAL ({tpm2_key_rsa_parent}),
> >  	parent		INTEGER ({tpm2_key_parent}),
> >  	pubkey		OCTET STRING ({tpm2_key_pub}),
> >  	privkey		OCTET STRING ({tpm2_key_priv})
> >  	}
> > +
> > +TPMPolicySequence ::= SEQUENCE OF TPMPolicy ({tpm2_key_policy})
> > +
> > +TPMPolicy ::= SEQUENCE {
> > +	commandCode	[0] EXPLICIT INTEGER,
> > +	commandPolicy	[1] EXPLICIT OCTET STRING
> > +	}
> > +
> > +TPMAuthPolicySequence ::= SEQUENCE OF TPMAuthPolicy ({tpm2_key_auth_policy})
> > +
> > +TPMAuthPolicy ::= SEQUENCE {
> > +	name		[0] EXPLICIT UTF8String OPTIONAL,
> > +	policy		[1] EXPLICIT TPMPolicySequence
> > +	}
> 
> [Severity: Low]
> Do these bare SEQUENCE OF definitions reject valid DER blobs that encode
> an empty policy or authPolicy sequence?

Addressed but I'll spare you from diff.

Br, Jarkko

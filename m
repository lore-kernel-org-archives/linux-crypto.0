Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730862;
	b=JlH5Uh0YMCK1MxD15os/kbfBhzVQqu9ws7cGAWObO41KWLszuyYSMQgNcyzw2Einirbe
	 9TfpGJu7/8wWruVktgv4X3Q1T5EY5sjIwXIPg+5KEum0bI7P7M01dJMbQIYbBMcZeQXL+
	 Q5hvqyc2DCpKzVHESYbzj/hKaxZgf3Sz2st9FF7m7aCr3e9jO7J3pGLn+eV9m1EsL9Idv
	 aDbPfOuEhECW5EYb1yLfw1wEVxk4PR0qZsvp6UPe0wl7WLTTKvtkMsCeqClAuYBHcqmi0
	 CV8MnHtn5Hmo6XJ1LOguas9TH8Z7jjEjK4qDUYq/GboWF0Wl9wzqvVQQY4lwOjGotEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730862;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MApALxgCPGHlOscL/DjfSxtzm/8baU810yUJODrsmZg=;
	b=eQivbxduYWnBswtmt341Yj4DIKIrTZ+26GF+JF9x5qYc81uVhIp2rS7J9wkjXJaijtVw
	 VDLBLUH+wzz0NOyRIZWk4nZfBopRHUDwJFeEhc0vGPKi2RxY27PILvMkUxHxT6g88FpZx
	 4ydtGVlR1CH8HwMyVBad4K0Q3cay97GVZ4psA3NAPE9iq3oVU/yGXDqFCssWdq7pAzEOA
	 lcdXzKJHgPXWCnJ8bnUdL3L6LFGj3kaz5SWLLa4GvYpK5dz9Let0CrOo49SkEwhPGyY7S
	 J/BRRg7xQmyq1Og04hO8cbFwXvyHlr5agRDlPoeBYYEXhpoLOnnxDnFpSUd9GTgBHhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ab6KGhyH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C5EA7606A32F;
	Sun, 20 Dec 2026 01:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ab6KGhyH
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D532D1F000D9;
	Sun, 20 Dec 2026 01:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797730862;
	bh=MApALxgCPGHlOscL/DjfSxtzm/8baU810yUJODrsmZg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ab6KGhyHF2chb50gccjUdkpFUchpy8BP5rEcx+MzJaKn9+T7GNBFssnLRAuBSEFYi
	 DMS3NcD7DXIOU4qy4Fx7tSZsOdQpia33pP2uKlDFhN4OGdoToIWVrQinJgrbpQlJZP
	 0B32ECC1MhgSQUYNkEPMhXVLRlG5HAxgmaaV3QVyo+Mfy+CoyjR86i/9tJS0wBXEMv
	 0nF+6sBODpYRB5ezCMR2WmB452NUiGX7Vrz7K8TBe9//54Tj1GyN6DMmXdI4fK65Rn
	 L9zWLyXcuk7GR50JZ5iuWPB34bfFD4hFq/6H+XUM1ByPUBXjoWh+Dfleg/UqnbFSlO
	 zmVwBbmk+ll7A==
Date: Sun, 20 Dec 2026 03:40:58 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
Subject: Re: [PATCH 15/25] tpm: Reuse a per-chip command buffer
Message-ID: <aycyKhBU-AzUXGa2@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
 <20261220011037.1461168-16-jarkko@kernel.org>
 <sashiko-outbox-280006@kernel.org>
 <aycw6QfQu0Q87Qzt@kernel.org>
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
In-Reply-To: <aycw6QfQu0Q87Qzt@kernel.org>

On Sun, Dec 20, 2026 at 03:35:41AM +0200, Jarkko Sakkinen wrote:
> On Sun, Dec 20, 2026 at 01:27:23AM +0000, sashiko-bot@kernel.org wrote:
> > > @@ -39,16 +41,15 @@ struct tpm_buf {
> > >  	u8 flags;
> > >  	u8 handles;
> > >  	u16 length;
> > > -	u16 capacity;
> > > -	u8 data[];
> > > +	u8 data[TPM_BUFSIZE - 2 * sizeof(u8) - sizeof(u16)];
> > >  };
> > 
> > [Severity: Medium]
> > Does removing capacity introduce unaligned 32-bit accesses on buf->data?
> 
> This was a bad idea, and I regretted immediately after sending the
> patches. Revert will be made, and the issue will get in v2.
> 
> Other issues are of 'low' priority, so I'll just briefly state that they
> will be addressed too.

I'll send v2 soon because there was also critical issue and I don't
for that reason this is yet readable.

I promise not to send further versions after that but I want
testable series out.

Even if v2 had critical issue had also a critical issue I won't,
as that means starting the holidays basically.

Br, Jarkko


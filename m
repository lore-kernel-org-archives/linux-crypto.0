Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797692991;
	b=NtJFMiX8mm44uFlWSp5fnHofLo/TPsF50pzSfQrS36poD505gHEaYMcJb/dOAoqRjJPe
	 /IB2JlC5KcDAm5xuPHxH9rlB0V9yjbDGfhwLDJO3Cbg+SA0b+zIfDl/eV43T92voVJkF6
	 IVUo6Y8zCOSkO5B7gSMVmHhR1l7+5b0qTrZZUXS0wxzZySRzw2A/uGQK7pDE0SR2MNWGf
	 vPs4bm5fkUIAavwx0ivdpGhKxzk8xWqu6/y3NYId/aFD7eUT9mHXxonqdxCkMNEmbLOgF
	 iMVyfRlDeImZpA3S4V1JmfmDWWcvjOgiYgF4hWzcYUOl98lI2kxP0/J1CpOxfK3Ppgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692991;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nPvS09hExEQUSbKarX1yKNjTQvuwSwDahhtwCxl9vBc=;
	b=hBYWkd09JxjDYEBp8eGdSpsOWE9/GmrWwyKPuuRJbWc6EtJ8qHeBktTEOok2tvW1r5v2
	 JOp90/A0UqMPrU0Ym6a5+DwLVfnB46BOeeiQGtgO68UtSortvezZ23Kv+F3nsdxXVoZl4
	 PJKK4riY6y60klfJxbg7ejTU0OZuVFakUFcRAodORdpbrAHhGlrvTpkhv/kAN60jAC2fl
	 w7FW48H3tnc+scb0xNvfDuRFWH6sYNkH5PdgG5QCXlrjfa3DiLzNmosMkaztXuvUUnR36
	 swanSTp18oPx7NfdOvQiPjo0BBOSoT5m2NFTvzc+DNIf0O2xmT6OrV2LOEUXDyJQL5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EWd4QscN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D1FA2606A32F;
	Sat, 19 Dec 2026 15:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EWd4QscN
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0D40A1F000D9;
	Sat, 19 Dec 2026 15:09:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797692991;
	bh=nPvS09hExEQUSbKarX1yKNjTQvuwSwDahhtwCxl9vBc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EWd4QscN87x7BoduotVeHbmC6D7yJ3NA0qVC4vvI2WTFa/4BJizq+gHG+i9SpmydN
	 uQtNi+CSt3avzIM/WrEjayACfwbExDvuGBTLgvhf9U3lYpsOTgBHFOq1bnCP4rOlzL
	 yLPXKWcX8N/iq1SlJUx73rVcwtmaYfavv9m9CajH3BFihr0YihokAcZFqGVeM0iU/s
	 9d0jVaUBkLDgTLykU5sgGCR/U85z2yV8bbli0cmO1/IZ6+EpXAC8NiVyrE8R9Uu+9r
	 pcE8zIFrxv+11ZzAky4BAJYeIv512cnG3NHuTbONmAYEdrFzJ2L6FVr4gtU4eefjfI
	 RBYHRRhZ4uABQ==
Date: Sat, 19 Dec 2026 12:21:50 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-hardening@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Ard Biesheuvel <ardb@kernel.org>, David Gstir <david@sigma-star.at>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Jonathan Corbet <corbet@lwn.net>,
	Kees Cook <kees@kernel.org>, Matthew Garrett <matthewg@nvidia.com>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH v5 00/38] KEYS: trusted: Embedded TPMKey policy
Message-ID: <ayZavgRi7GnbNXO7@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
 <ayVjrI4vl73ewgq8@kernel.org>
 <ayXvrMMxuND785Ti@kernel.org>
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
In-Reply-To: <ayXvrMMxuND785Ti@kernel.org>

On Sat, Dec 19, 2026 at 04:45:04AM +0200, Jarkko Sakkinen wrote:
> On Fri, Dec 18, 2026 at 06:47:40PM +0200, Jarkko Sakkinen wrote:
> > On Fri, Dec 18, 2026 at 01:50:28AM +0200, Jarkko Sakkinen wrote:
> > > OVERVIEW
> > > ========
> > > ...
> > 
> > All the Sashiko issues have been fixed and overall things are more
> > polished but nothing really outstanding that would shift the big
> > picture.
> 
> I'll split this into two parts: the driver improvements part and the
> integrity part:
> 
> - The driver part will start from v1.
> - The integrity part will hold and continue from v6 after the driver
>   part has been completed.

$ git diff --stat next/master..tpm-driver-improvements    |tail -1
 24 files changed, 1192 insertions(+), 1503 deletions(-)

Improves performance and stability on device node binding, resource
manager, tpm_tis IRQ/poll path latency and zeros out post-initialization
kalloc's i.e., fallibility will be only defined by TPM command success.
Also, removes the patch set horrible HMAC boilerplate (will be handled
inside `tpm_transmit_cmd()`).

/dev/tpmr0 device handling is something I've wanted improve for long
time so I implemented that as the cherry on top, and improved further
patches, which are cherry picked from here.

I think this is a subset that is pretty no-brainer for anyone, and a
better starting point overall to do integrity part later on. Now
this patch set has no focus, regardless of quality (good or bad)
of the patches.

I think that one ladder building monster patch set was mandatory
to do at first because now I know what kind of blocks I need,
and this helped to uplift tpm2sh maturity heavily.

I mean it was mandatory if we EVER want to get this done (and
we will).

Great ending for the season...

Br, Jarkko

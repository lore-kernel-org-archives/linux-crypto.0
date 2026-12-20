Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763959;
	b=Y0xYRIqPWloLpf4+V00EMhF+ZVeYJA7FAKcWVD/N0end/ax6v54MmF66EwjIpQSXADBK
	 pTfHKQKZRGQYKa2CvQUF9WctRLGM/64BeYhdQh8UEgtDb1dGjtiT+M5uZV/P09Y36oRMw
	 qVtIliObk1yREC62Uq3qsUSsbz9tGIeJDLdXGdDqDvFZLDXk/pVJFwrjrvAntFLnAqWt7
	 +Itk8b4NYdrharRMwywoYdLC3ACYC7A/m6Z9iqen4bfKnpCizSP/gvE/TTxtmQ0X9GUyj
	 mNE+H7dNYPVWmxYvqBhgyiMRUEAQi+xc2Ann/Fn+2FoUlm9n0wVeoNQweunJPJgNWHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763959;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eRCYnJQUdFnEvPaUNQNQwqnSEtkPjOQ2zBUL/WorWnI=;
	b=k5EvAg1x0rAz9XlUlvjgZMjsfc+bgGk110bgeVG4qLnuZGAVYVVlDnIJBJ1WGsm44hTP
	 pa7uj8T9jYgfiQdNDf33LknmezG3ZWLhxXOXQOZgnTQ/ZBaBE+dqpCIO8jguUXpyE7Ssp
	 ED8riX/bG0h3wwK3g0WNEiYxUBBrOOptBNPEvJWjbU7JvvEfudXceiCyvZ6SZ+02diVek
	 W7HoN4P24T5dhGrKK/kLXPjT71qtG45vty57+gLpXcPvXP7zyZn84ZgCiOSrwKM9FIJ3E
	 IpEzLsDqkivcfVhKWN9rR/Jz/mhWYTKsd5BD25AHPVhs37F2QvaiRVYwohTSUjsbuDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVjeEifr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 92E31606A31A;
	Sun, 20 Dec 2026 10:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVjeEifr
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C69B81F000D9;
	Sun, 20 Dec 2026 10:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797763959;
	bh=eRCYnJQUdFnEvPaUNQNQwqnSEtkPjOQ2zBUL/WorWnI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VVjeEifrSvzYxr1lY8GIbAPqK+xHNliFRzr5lrdUxHtKwB9qLf+93jnbSZ+6KoZSw
	 yc9j9/hwwJceaclpG2I7CAgfteOEyA59x5DiwanRBZKNWwv81gbzgOboiprcSrKXoK
	 7DXpLRcSPSsStas/AiCr29AcdUETUl5F6UfQGzbM7ozCq1+XavWiJx+t9NFMCNyLSL
	 zv0mNGVvqwexZVt4QaIwqdEKwoQ9+AONRBsQMLNOvDpfmLNxLRXHHLPCy6/OiAe69x
	 lQlzAUsH9TCbh/mrR9hEwyqduC2xKgruddSe+uJjPkv9IuLPHqrknGsuDoHDi2uuEU
	 w4Mj6AQrcWpIQ==
Date: Sun, 20 Dec 2026 12:52:35 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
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
Subject: Re: [PATCH v2 02/25] tpm: vtpm_proxy: Honor O_NONBLOCK on reads
Message-ID: <ayezc_NFWte7eKo7@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
 <20261220023749.2382873-3-jarkko@kernel.org>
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
In-Reply-To: <20261220023749.2382873-3-jarkko@kernel.org>

On Sun, Dec 20, 2026 at 04:37:25AM +0200, Jarkko Sakkinen wrote:
> From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> 
> vtpm_proxy_fops_read() waits for a TPM command even when the emulator
> sets O_NONBLOCK. If two readers wake up for the same command, the
> second can return zero bytes because the first already cleared req_len.
> 
> Check req_len under buf_lock. If no command is available, return
> -EAGAIN for O_NONBLOCK. Otherwise, wait and check req_len again after
> acquiring buf_lock.
> 
> The wait condition and the status callback run without buf_lock. Use
> atomic bit operations for the flags and pair the lockless reads of the
> request and response lengths with WRITE_ONCE().
> 
> Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
> Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

I'll drop the two tpm_vtpm_proxy patches from this series, and
make a dedicated series for it.

I have more improvements for it and it is not interesting for
the integrity features.

It's main use case is e.g. SoC's in FPGA R&D/preproduction; or
where I've seen it being used.  However, it lacks the main
feature for this use case, which would be boot time deployment,
which it existentially must have.

With FPGA given extra slow init and constant triggering have
devastating effect too. It's like if on ASIC we get the init
to 50 ms then on FPGA it will be 1000 ms.

Performance comes first but boot ime use case will need to
be addressed because it actually has a niche but important
user segement in CPU/SoC/silicon R&D, which it right now
just serves extremely badly.

Br, Jarkko

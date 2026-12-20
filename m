Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774916;
	b=wXdoMy9hJu2fNnV/iuEobeBrLCvDJpxnR32YMcBP6pFVwCHW/QX4aDWh+8+4V4jnzmww
	 RRRb1vSj3z4krCHml257AZf77D4YokQ4XUH9WM0frqZDnf3vzYgjB3usztwWENpUN68s/
	 U1nSMW6rZ69qIc8trXH5STxZ8O4mzCQzTw7M28hqlURN5MXFpn6fEnBSYxgpUxr5/xsaL
	 ypxO2rhxT2ZKtbPOaqJYCKgk11lPJEcFkmmqVcIUrcTou6vDKMuyCWjYNXmaK69pswySX
	 wgEaSSzfZ3Q8Hhl6NQV9pJc2JhR7nA4oZAjOiTF3Q10wMrinOF/S2ER7AKxNSpxV26Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774916;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rc6LkCsvWEutRGeRI2NcPyZEW7iUqqqo8x+tzCi/vUE=;
	b=IwTWHWjztglwMn3Yk0cFIrPb2P0RWclyGP6SeChIZVXr0DvdldJB0A4PaTvHm/UEHnQa
	 K1J/HYJLPz1FHqW/ckGfWeyYgnTLMP6Hfxy654NL5c1EjrpJ4Wj35I0LtXUYB4JbFtHgA
	 HA4ZXogK+oJTuoia0jcCx9di6D9XzS0yGI/Vr1NCmKIp66wJBd5W8xCuz8ZCPdfOAD6l9
	 tHCBj4w8Xq0k4usmAh9CBS5/GtHMqZZUOCzlppdbBsiAnUfBOOEn3PH23G6yA8/X5NZq8
	 +lylg+VkWIeKnPJE4mczfKLX+4u/8iRrNIzG4ewOiT2FEN5BT/TZT9aTKJ9MehaAszw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiUEb3rg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B895E606A31A;
	Sun, 20 Dec 2026 13:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FiUEb3rg
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0A98A1F000D9;
	Sun, 20 Dec 2026 13:55:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797774916;
	bh=rc6LkCsvWEutRGeRI2NcPyZEW7iUqqqo8x+tzCi/vUE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FiUEb3rgMbEdeLthKKCx7QvucWfjBlTA5xaKzwhPL1eK1fdsD8d0Vl6PFQJdYXzkM
	 IoOkd9iU+kGmk6Fvmx2+a/nnlZRr5OP3RBibg5z5uccGg/doIZGaHkfJHoDxUpHVgI
	 Lb9NPhixyTPCntxoGxXXi4V7AK4RnUJgGk+Seo9sMAmIQYbSJEQwZ0MWBXf4mMhX+f
	 22pJaVPAkVIh4hWNKcfdffMiNs7qSoPA8ivGoMwHtOrB8R7gBG38nuf45Xbk3VfzBo
	 bcU6Z0qR1T4W0bdtaPhAERmLkfsSpUDDm6bgdByQAu0IDubW7nhN4NkknmsLPUPqSm
	 u5wDf3JBEEpTw==
Date: Sun, 20 Dec 2026 15:55:12 +0200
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
Message-ID: <ayfeQLbAzidyTY5q@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
 <20261220023749.2382873-3-jarkko@kernel.org>
 <ayezc_NFWte7eKo7@kernel.org>
 <aye0UlSQioaDdTaC@kernel.org>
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
In-Reply-To: <aye0UlSQioaDdTaC@kernel.org>

On Sun, Dec 20, 2026 at 12:56:22PM +0200, Jarkko Sakkinen wrote:
> On Sun, Dec 20, 2026 at 12:52:39PM +0200, Jarkko Sakkinen wrote:
> > On Sun, Dec 20, 2026 at 04:37:25AM +0200, Jarkko Sakkinen wrote:
> > > From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> > > 
> > > vtpm_proxy_fops_read() waits for a TPM command even when the emulator
> > > sets O_NONBLOCK. If two readers wake up for the same command, the
> > > second can return zero bytes because the first already cleared req_len.
> > > 
> > > Check req_len under buf_lock. If no command is available, return
> > > -EAGAIN for O_NONBLOCK. Otherwise, wait and check req_len again after
> > > acquiring buf_lock.
> > > 
> > > The wait condition and the status callback run without buf_lock. Use
> > > atomic bit operations for the flags and pair the lockless reads of the
> > > request and response lengths with WRITE_ONCE().
> > > 
> > > Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
> > > Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> > 
> > I'll drop the two tpm_vtpm_proxy patches from this series, and
> > make a dedicated series for it.
> > 
> > I have more improvements for it and it is not interesting for
> > the integrity features.
> > 
> > It's main use case is e.g. SoC's in FPGA R&D/preproduction; or
> > where I've seen it being used.  However, it lacks the main
> > feature for this use case, which would be boot time deployment,
> > which it existentially must have.
> > 
> > With FPGA given extra slow init and constant triggering have
> > devastating effect too. It's like if on ASIC we get the init
> > to 50 ms then on FPGA it will be 1000 ms.
> 
> This thought came up after I got "ASIC versions" init from
> 1000 ms down to 50 ms, which is already much more acceptable.
> It was quite horrible to work on a RISC-V SoC on FPGA with
> the current driver few years ago.

So to put other words: I know it can be useful when you need it
so let's fix it:

1. Performance and availability stuff that I'm working on now.
2. Boot-time static executable payload.  We'll see when.

Second is a sudoku of options but it can't be as tricky as SGX
at least. I try a bunch of approaches at one point. 

Br, Jarkko

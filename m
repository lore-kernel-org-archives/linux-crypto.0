Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764182;
	b=1gtg0vAlPmdVrY2/dg8pFXF/i9Ncv88zoTnktC9L2lqYb8IC0iHjhdN7pN+DyO2h4nJu
	 wvcE3n2D3KXT23WUhsgLB89zL5P4jcjQ1XkrtAvWJ18exk6JgodPjMVHWvruUPtKuYZQy
	 ILpOPo3EITXi0E1c67DgzEM0nn9a5nwK6nulf9xyate3ZkErXdHiiQaPog9trAW0FyJ+U
	 Cj3iH6jFCxKpUYQSD7TOEtgqZy2KxY/44x4rK/j47wN48Pwewd4TXyL93JzU7cgerx+Ev
	 qnpEnNPVSKP6t4rvKlgXCUfVY5zELVOGJ4FIoW4RDvTUGdrjatLGcdhTRIPZpQFruuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764182;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GJjPa6PqG3XbXZ/TS2uubhagot0gdy9hGI3aH9cNkwo=;
	b=ECSmUgr88rQshekKu2RoCmdVQyCWJVX6LpxqBtHmcaygr4dwoZpZwgJrmKPC1PAoKhqt
	 1WLxHKP2kh0oXJQCfHhzJb8d+6fV0HM1juFN/FU4iRbtvZWQiep5yiC1DdCArZK8lfuZy
	 q5qiH4mSL0ELGxJPwU3uvcKOVCT0hDoO0m5xT+rd1Sc53yYBw0xMu/8LjH5jTk/Lyt1oR
	 1/rBIuBnbMQ/EdVt4wDOydhmg7I+12u9MdnI0W3s6+FIugRvRoPuvLLwc4ixGGfoEkv1W
	 fN6b9k1GUHcOGFoWma7WXIiiQkjPtKV6e7rlEdJ/RC0CDwg09mFVcKZ6Xs/p3loUi8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmSb0WJn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5D53E606A31A;
	Sun, 20 Dec 2026 10:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmSb0WJn
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 673341F000D9;
	Sun, 20 Dec 2026 10:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764182;
	bh=GJjPa6PqG3XbXZ/TS2uubhagot0gdy9hGI3aH9cNkwo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YmSb0WJn22Q+7dZ5ldLM09XiYzYn2zm3yA+3cLo+YMbD74M3o5bOVJg5FAVtIMnUk
	 bb4uRKHHng4pTL7+SCCqlo5k9wVcUrN8fGXoO3+i0B8mroURUcc4FvRto3VNih7Wq1
	 FEPj1L6izOgtmtSnsQjWB+/kVVg604yKRXvKSw9cfeWXtdyeNcl2TmHMX3Q8RmxFlG
	 ubbmvUgM5cuo5nYiQ35muSt+/QQFZYQMySKUEBHOvJUkTrjqrWectSCIgZNHGD0M3J
	 NF3AB1lMALzojmWcjcgZOMfo1/hxRxU9urADqs2euiDb3vPOnKgomDhXFBC2N+OIUi
	 h7ltKwUSKwQgw==
Date: Sun, 20 Dec 2026 12:56:18 +0200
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
Message-ID: <aye0UlSQioaDdTaC@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
 <20261220023749.2382873-3-jarkko@kernel.org>
 <ayezc_NFWte7eKo7@kernel.org>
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
In-Reply-To: <ayezc_NFWte7eKo7@kernel.org>

On Sun, Dec 20, 2026 at 12:52:39PM +0200, Jarkko Sakkinen wrote:
> On Sun, Dec 20, 2026 at 04:37:25AM +0200, Jarkko Sakkinen wrote:
> > From: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> > 
> > vtpm_proxy_fops_read() waits for a TPM command even when the emulator
> > sets O_NONBLOCK. If two readers wake up for the same command, the
> > second can return zero bytes because the first already cleared req_len.
> > 
> > Check req_len under buf_lock. If no command is available, return
> > -EAGAIN for O_NONBLOCK. Otherwise, wait and check req_len again after
> > acquiring buf_lock.
> > 
> > The wait condition and the status callback run without buf_lock. Use
> > atomic bit operations for the flags and pair the lockless reads of the
> > request and response lengths with WRITE_ONCE().
> > 
> > Fixes: 6f99612e2500 ("tpm: Proxy driver for supporting multiple emulated TPMs")
> > Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
> 
> I'll drop the two tpm_vtpm_proxy patches from this series, and
> make a dedicated series for it.
> 
> I have more improvements for it and it is not interesting for
> the integrity features.
> 
> It's main use case is e.g. SoC's in FPGA R&D/preproduction; or
> where I've seen it being used.  However, it lacks the main
> feature for this use case, which would be boot time deployment,
> which it existentially must have.
> 
> With FPGA given extra slow init and constant triggering have
> devastating effect too. It's like if on ASIC we get the init
> to 50 ms then on FPGA it will be 1000 ms.

This thought came up after I got "ASIC versions" init from
1000 ms down to 50 ms, which is already much more acceptable.
It was quite horrible to work on a RISC-V SoC on FPGA with
the current driver few years ago.

Br, Jarkko

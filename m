Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566538;
	b=A5n8bt71GmtcmpS/VP1DIkLZrUcTHuELMsvlxQ9Dl3lQz/CoMRkLOuy446KXn9X2Ehgm
	 r4SWW7lFtyG5inaZx+8+2BrzGQayIcL8XnKLFCXlyuxP3a1QdMi4A9Un1o8dw/LhcKIn8
	 8fpQO1hYiAJIJdufNSJ2iNgI9HoemZEBUb6blktzrUpfDLRcf8oeCH64JRFFJQGO+bbK0
	 5E9oHqyRzarufW0WmPBN3egVRT75eREQs+akwpgMESdMIKP2HeF4IZyXjJvH5RC0YGdtV
	 /TcRdSippXkKJC7wI4dd1Kquo4YHF7pVEt7lOCgnMjubvf7+qdZBJclGHHeXlBrkxrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566538;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gU5PLwY8oh6oICc5Oje6GfiH+B+yu8b4mQm0yqew7TM=;
	b=5sLjeXkaXJMGH18GHcXMWA2Mksy1YED4ap1Gz1dvA/Hhe2Pa36jq1IFdq4yHmsGnlJpp
	 jsO5EMB0BnAhhVKH3PxGrMpFF0NUISKQt7ot45ugeRAi+3uB2541eoeDue2GYVaxlqdqj
	 z3qKf1YUc9n69M1JTNTFg07xynS936O3ZFdzl8JIUFQVsd4YTVceYfpxPqycnPeijR8Um
	 q0zQChO0nBb/QgixGLPIO+R6BIYLzTmq2xZPXzOIX84nmvpftgz1FBUWPimzQPyMo5gmD
	 xbEyzSFQ2qkNGmDMUvxN2jfoqhrb44he/b18QdJS70Vo9kfDC948GC07BK63I6zRU9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M/nuvl51";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 15107606A31D;
	Fri, 18 Dec 2026 04:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M/nuvl51
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 11D711F000D9;
	Fri, 18 Dec 2026 04:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797566537;
	bh=gU5PLwY8oh6oICc5Oje6GfiH+B+yu8b4mQm0yqew7TM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M/nuvl51Li0+yZ6J4Svg/cubEu7xBEkpI3M+nECWvOKlmZ6zXI0P4dsZJrfpk/v8u
	 BalT0BOiwaPcoy5zoSMIgjMIBXyWc1ttn3x+TOvp9/TEvvlZ88rfB0jAeUHC53B4kH
	 LKNP21Z0Uid+O65ZOlrZI7YFs2C6VLVf8RNw5iya5x1nZ+B9i6ctHXnJ1q134vEgeB
	 +XE2cFkb4Q68nC/IKr5yJ+wbFYRlDGYo1btFIPCGR14nxwKJvGAqCuUI3nmn8NjjXI
	 1SObzyaMejT3mlcC35Q04PlCADha7ePJT8HC76O8rPSFL6E/Ygg1AolWuwA1gzGAij
	 Oh7ayoE5Xbvsg==
Date: Fri, 18 Dec 2026 06:02:13 +0200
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
Message-ID: <aySwRbKPyFq-i5fp@kernel.org>
References: <20261217235106.2732079-1-jarkko@kernel.org>
 <aySFAiD6byH5-1Zs@kernel.org>
 <aySkmM5yK6Jt0HHs@kernel.org>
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
In-Reply-To: <aySkmM5yK6Jt0HHs@kernel.org>

On Fri, Dec 18, 2026 at 05:12:28AM +0200, Jarkko Sakkinen wrote:
> On Fri, Dec 18, 2026 at 02:57:38AM +0200, Jarkko Sakkinen wrote:
> > On Fri, Dec 18, 2026 at 01:50:28AM +0200, Jarkko Sakkinen wrote:
> > > ...
> > 
> > Mind the few minor Sashiko issues, I think this is the first version I
> > can fully stand behind.
> > 
> > And it also pushes forward lockdown-hibernate progress.
> 
> Sashiko issues were easy to sort out.
> 
> I also s/tpm2_sessions_init/tpm2_integrity_init/ as after these changes
> that fits taxonomically better.
> 
> Finally, to help with QA of features like this I brought back a feature
> to tpm2sh that I removed year ago because the core tpm2-protocol crate
> was too immature then.
> 
> Taking the benefit of tpm2-protocols complex zerocopy pointer types for
> the on-wire data, the upcoming tpm2sh version can:
> 
> 	tpm2sh serve --vtpm <path to persistent storage>
> 
> I also made the interface compatible with QEMU's wirings used normally
> for swtpm. This can be equally used as TPM emulator in kernel testing.
> 
> As of now, I would recommend swtpm tho because this is still a new and
> immature feature.  Not yet available but ought to be soon...

Making a release:

	commit f6cc56a64b0dc5e936cf95550a9112aa3a3cf245 (HEAD -> main, tag: 1.5.2)
	Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
	Date:   Fri Dec 18 05:57:02 2026 +0200

	    Bump the version to 1.5.2
	    
	    Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

	commit df6f7238f24ab2ee9a8f04c09ff4f9196c00f3c1 (origin/main, origin/HEAD)
	Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>
	Date:   Fri Dec 18 05:54:28 2026 +0200

	    tpm2sh: Serve a persistent TPM emulator to QEMU on Linux
	    
	    The in-process emulator loses its hierarchy keys at exit and has no
	    external transport. Add a QEMU control socket and command channel for
	    one guest. Require an explicit --vtpm directory, lock it before binding
	    and atomically persist hierarchy keys and persistent objects there.
	    
	    Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

Br, Jarkko

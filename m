Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364194;
	b=qBPYldyqa1R1Aph3ywMVs7NgjE6oiX+wBDvtxEUM5p9Ukgu4VROk1SrqVaEA1BGmgMoq
	 z8DN3nicCC66mO8qtlGo9LNfrC6zUiZy/ZCFTcrOiCxWooVUsCg+qE4s8xWowuQDg1JOG
	 iMwp/I5nMh6FDvvg5ISlwbhYxl8XLF/vL/1czcd6+gVAhd4HfOU/+cN1nqA+PXRW5Z9Mg
	 twQqkEnpiqj8IvE+wxfRpQ4k/yDt/migN6RXtiGVS7LtK3EIpNZ3SdX9/HAR+2RZGm/we
	 m6kbujCjRWQ7SJU/a0G9YD2esqFpRPBYCCxDyWJayY45Ya5/RCOKwJdN+LO82Sav0qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364194;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Newsgroups;
	bh=X+D3t9WuMRMLAmqi0MUOtY4fJ+G9J8VgOtI4J+h2Y1c=;
	b=jq0bO1FCvBhlDZBFm1mb77BDmo39ftvO096HxLmvaCroEGk4dlwW/PZoEtgIqJd5W2hm
	 sBRs7wtK86K/zmz8dsdURbygvtfpAURLbZfjyZvpK7q6j+P3tvR2KULfAC94L36laJf8a
	 uBdeyHAIDeUobb87AqFS6VzuIi3p0JHkZKdzQt6ys8U8J7vkdfLbZ4deKpv8vggTPcJQj
	 LvVEaVz1NPxV47skIh2pRvUQlsedk3Cm5YkzqupZ6Hv7AD6GeOHenXgiVO1Zi5fjqWWs8
	 Ulg89/6n+S2S20IVKM3FqpmPjFDyuKg1K5Xh42XXJlMA7DWbrTcdTiqUuLPppui6UbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=GcVz04TA;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3516D606A32D;
	Fri,  4 Dec 2026 06:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3516D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=GcVz04TA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:from:
	content-type:references:reply-to;
	bh=X+D3t9WuMRMLAmqi0MUOtY4fJ+G9J8VgOtI4J+h2Y1c=; b=GcVz04TAkdXiXjlr9B1yFt1IDJ
	JEnKP0coEzwF5mTlwcJaKclXWnl/bPGCvnXLSUgGpafgola9L9JJ63B/L9AwfD3HarPH8SIZq7Ht7
	Sc0Wval3apONLKmp9Ky/3x2DM154qZNCQJN4Xy5bYYEHcJzNeqPTTfguQVzV/TTaR3ykBEvw28kMQ
	AG6PGYdsadKvD9gttbV3nob1pHZEFatOtJOAgFQ0+GnU9OppYfVkZSQGS1UukIFukjo+YAThUJV7k
	Rd8rj49PkJqNarrRdwrp1R0DPXmZ4TQlOjtRBOkwYi95L4s/mfseTz976RK1Vk1gZVF76Z/QVrS5N
	6bZU1inQ==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.100.1 #2 (Debian))
	id 1xZMNy-00000005F6x-2Ht0;
	Fri, 04 Dec 2026 14:03:11 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Fri, 04 Dec 2026 14:03:10 +0800
Date: Fri, 4 Dec 2026 14:03:10 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: shyckless@gmail.com
Cc: ashish.kalra@amd.com, john.allen@amd.com, thomas.lendacky@amd.com,
	linux-kernel@vger.kernel.org, linux-crypto@vger.kernel.org
Subject: Re: [PATCH] crypto: ccp: Require a writable file for SNP_COMMIT
Message-ID: <axJXnl9A5MI-KS7Q@gondor.apana.org.au>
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
In-Reply-To: <20261118-ccp-sev-v1-1-76894536031f@gmail.com>
X-Newsgroups: apana.lists.os.linux.cryptoapi,apana.lists.os.linux.kernel

Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org> wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> sev_ioctl() works out whether the file was opened for writing and passes
> that down to every command that changes platform state:
> 
>        bool writable = file->f_mode & FMODE_WRITE;
>        ...
>        case SNP_SET_CONFIG:
>                ret = sev_ioctl_do_snp_set_config(&input, writable);
> 
> SNP_COMMIT is the exception. sev_ioctl_do_snp_commit() takes no writable
> argument and runs SEV_CMD_SNP_COMMIT unconditionally, so a process that
> opened /dev/sev read-only can still commit the SNP firmware version.
> Committing the current firmware updates the committed version and the
> reported TCB, and prevents rolling back to a previously committed
> firmware version -- the kind of state change the FMODE_WRITE check
> exists to gate.
> 
> Pass writable to sev_ioctl_do_snp_commit() and reject the command with
> -EPERM on a read-only file, like the other state-changing commands
> (reset, PEK/PDH gen, PEK import, SNP_SET_CONFIG, VLEK_LOAD).
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: fad133c79afa ("crypto: ccp: Add the SNP_COMMIT command")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Compile tested only (x86_64, W=1 and sparse show no new warnings). I
> don't have an SEV-SNP platform.
> ---
> drivers/crypto/ccp/sev-dev.c | 7 +++++--
> 1 file changed, 5 insertions(+), 2 deletions(-)

Patch applied.  Thanks.
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

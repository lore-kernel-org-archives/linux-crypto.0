Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894837;
	b=YUUXusjmA4v1iQC6Bpcg7hDTa+yaUtgdamIM+atbKQf4sEHanosKKP00mU+ZniVgGG42
	 2l7dWcvBt88C2xGLGEydgbycbhlQVCIaoYgajLJP5CSMIyPpaak6/sQR/j4dymmNVWvrY
	 DvR1uhRJJeyxuTya+2dTS/GCkdPnctWrWJ2AL5x9XE6fgiMwHCLvOTmDuhhYwO9Rj2bwa
	 2QtxFjGXKSdcxKMS8bEQtPFKMKOoYadRkkz/e33L+XfSGxozdYKFRKD2BeLaJid5dybiq
	 Etqe4nMQhPNn4/vZObgpkwh/e3HnKmDMZBurgd3HGEVtPqGtpcHmm6bMS1QQOvJ5Oyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894837;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GHoYCIwdrpxG2YV5pNlqJbAo/Tb955S2llfS4nBZDf0=;
	b=ahjSPv1Cqj/KS5S1EPdk6//KRCM7qYj3FqqQvfPcYQjhCmUL6jKfMV45+v40S+uIDVik
	 yEMgDg/5Gr0W16hsFVL61N0S5/MOiu1OHT1OL141hgJk9eDGRla2m0EJlX/WNbQsyPzM6
	 AvYUs6WFDQAWmR0d8VTk41wK3D/cLrfnJR8pjmssmSmY2FUyh2xUveGvDUqR4DYoL6tsz
	 qxRy9niHSf/JgjwuV+8me+8wZJ646iM0KCpETTfJCwCQaPmGwpn07TbsL7KYrp1LEfllg
	 A3hYn90WeKQqBHlg8Pp6oMSt8FLIGIl4njGwIlUdfSrlAEdU0G4/+V8d2eoMvKhOuHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OU+werx5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6F871606A31A;
	Thu, 10 Dec 2026 09:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OU+werx5
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2D5B31F00936;
	Thu, 10 Dec 2026 09:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894837;
	bh=GHoYCIwdrpxG2YV5pNlqJbAo/Tb955S2llfS4nBZDf0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OU+werx5cRaTslP7RRNl95h+L1oDHQvZeMr2jnFkj2vqRBU5tCMDxL4vqYKHCDRSE
	 yBFoG2evdF1FFwPmBicxv2O2wyRsxi15DjQeRhWGr16e3+zPcWbBwfCuBqo6LsDGMe
	 kKL2KvoUt6sHR5nooq1LobWoE6MyBphA1qVw4s4Ls+u/INaCs/KXIthRDpuyS4tir6
	 PQ5nFUROgHxa2ZXK1a7RJ4pvaUxaxNu/SDmPk45BPyAE+5syOg/qbnRxYkFDvNdg7L
	 Z+JaSPCCgZdFcrdJyUrGEm9fme3Oa9fMpqMcV+E82Kl0B9XwJj7cmFcAnuNaB5HGbA
	 VdGQFZxwiLcrA==
Date: Thu, 10 Dec 2026 10:27:13 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, LABBE Corentin <clabbe.montjoie@gmail.com>, 
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>, linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] crypto: qce: Preserve negative destination SG errors
Message-ID: <wi2d6k22zhn6he75gizprdkcl2wc6y4kagx74j6u2zzxidjxbh@oxbnfkm3iwur>
References: <20261210-qce-sg-errno-v1-1-5e3118ec410d@oss.qualcomm.com>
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
In-Reply-To: <20261210-qce-sg-errno-v1-1-5e3118ec410d@oss.qualcomm.com>

On Thu, Dec 10, 2026 at 12:23:39AM +0800, Wenjia Zhang wrote:
> sg_nents_for_len() returns -EINVAL when the destination scatterlist
> cannot cover req->cryptlen. The skcipher request handler negates this
> negative value and returns +EINVAL to its asynchronous caller instead
> of reporting a failed request.
> 
> Return the negative error unchanged, as the source-list check already
> does. This fixes the internal completion status for a short destination;
> normal selftest vectors do not exercise this error path.
> 
> Prepared with assistance from OpenAI Codex.

This is irrelevant for the commit message, please drop it.

> 
> Fixes: 4fa9948ca5bf ("crypto: qce - check return value of sg_nents_for_len")
> Link: https://lore.kernel.org/all/sashiko-outbox-242397@kernel.org/
> Cc: stable@vger.kernel.org # v4.5+
> Signed-off-by: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
> ---
> This fixes a pre-existing error path noticed by Sashiko while reviewing
> the QCE skcipher DMA-bound patch. When the destination scatterlist does
> not cover req->cryptlen, sg_nents_for_len() returns -EINVAL. Negating
> that value in the request handler changes the failure into +EINVAL.
> Return the error unchanged, as the source coverage check already does.
> 
> The error was introduced by 4fa9948ca5bf, first released in v4.5. The
> patch includes the corresponding Fixes tag and a stable Cc. It applies
> directly to next-20261208, 9506959bd8b3.
> 
> Testing:
> - Tested on Kaanapali MTP (SM8850 revision 2.0). Probe observed internal
>   completion statuses of -22 with the fix and +22 without it. The public
>   entry returned -22 in both experiments.

This is because there's now an earlier check in qce_skcipher_crypt()
since commit bbaf9aa906cf ("crypto: qce - Use fallback for fragmented
skcipher payloads"). 

With that: do we really need this at all? I mean it doesn't hurt so
FWIW:

Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Thanks,
Bartosz

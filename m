Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010731;
	b=MaK30L9u5T99Ul+e6LuBcNa0oGkDAaE5R3brz3ctTsjyDR5lbWesAK7Z4lbDhzr9XB/r
	 AHkUcyLTI4ehRYB1R3KIEKQlk/IQvRmFJLBIht/nR3h9IMgskWgaKuX8PaosWsPWG3YQN
	 JQc6uWb9GtYzg52pHw+SufMaNQgXWPsIreDcxQ9tU6N+dOk0/lqsqWanv9h+iaX86LIos
	 GMwG6lN2NFfVcTSynxX7hWKJGA7ngrMua3chDlPkGVNgBP8Uai33ZhWZxQdPnrocVV8r2
	 1LDE69p4lYVF9Swh04ywaExsEl52jp0G0vW34+gGNX2QU9TFRqDmbhjs6+O8cFqmp0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010731;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=P5JUivoGSnl3uqwdI+LD11oaNF8eTmnoHsvKjM3gxoI=;
	b=nbLYCDpEJ7BbBR/457rKliLgR7vO6NDraz9HfyjUwksS0KJDioJx3ZRH2g+PVwAZWfKB
	 vZFa3O7pwpO8oCDTPTRCL5KXuB4i9GOOt0D7bAsW8xpvGdUOMq+t0iksuexucX8c8hc3W
	 zyKR3D9+1HHcYi/QnIucX4l+Ci2lXPlHlfH4Jw9rF4b0qfj5ua+OkKLkiCjI0J4X7KvM/
	 EgZ46WiFte2z0uxr5NdBFa8RlGmWZ1tFBQugXl/TJqCyMoXd8sV5mSoqs2ojM6PHC0HDW
	 MFVeIyB3M0bt02yarOi0VsbViy/sa7vdxNIzGugOF0B+yP99Ai6IZHwFSXTGphDGHfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618F9606A31A
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 07:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 618F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 0335ddc8fea211f19a56ed5b684f684d-20261223
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_PRE_RE, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NAME, IP_UNTRUSTED, SRC_UNTRUSTED, IP_UNFAMILIAR, SRC_UNFAMILIAR
	SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS, UD_TRUSTED, CIE_BAD, CIE_GOOD_SPF
	CIE_UNKNOWN, GTI_FG_BS, GTI_FG_IT, GTI_RG_INFO, GTI_C_BU
	AMN_T1, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:86485785-4367-49db-b7c6-faad573a6de6,IP:10,
	URL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:35
X-CID-INFO: VERSION:1.3.19,REQID:86485785-4367-49db-b7c6-faad573a6de6,IP:10,UR
	L:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:35
X-CID-META: VersionHash:7db8b62,CLOUDID:95911ff548ecbdeaf5594a1555725603,BulkI
	D:261223152524ZWGRR70Q,BulkQuantity:0,SF:17|19|66|78|81|82|83|101|102|127|
	153|850|865|898,TC:nil,Content:0|15|50|99,EDM:5,IP:-2,URL:99|1,File:nil,RT
	:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP
	:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 0335ddc8fea211f19a56ed5b684f684d-20261223
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(36.106.123.253)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 308897396; Wed, 23 Dec 2026 15:25:21 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: Guicai Ma <maguicai@kylinos.cn>,
	linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Subject: Re: [PATCH] crypto: af_alg - fix swapped poll keys in the socket wakeups
Date: Wed, 23 Dec 2026 02:25:18 -0500
Message-ID: <20261223072519.2192998-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223054123.173229-1-zhenwenliang@google.com>
References: <20261223054123.173229-1-zhenwenliang@google.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 23, 2026 at 05:41:23AM +0000, Zhenwen Liang wrote:
> af_alg_wmem_wakeup() signals free send space with EPOLLIN, and
> af_alg_data_wakeup() signals new data with EPOLLOUT, while af_alg_poll()
> reports writability as EPOLLOUT and readability as EPOLLIN.

Looks right to me: the new wakeup keys carry the EPOLLIN/EPOLLOUT bits
that af_alg_poll() reports, like sock_def_readable() /
sock_def_write_space() do.  Leaving the sk_wake_async_rcu() calls for a
separate change makes sense.

It also applies cleanly on top of my pending af_alg series [1]; if this
goes in first, I'll rebase 2/2 of [1] onto it.

Tested on arm64 KVM (KASAN, PROVE_LOCKING, UBSAN) as root on v7.4-rc5
plus the af_alg files from herbert/cryptodev-2.6, using cbc(aes)
skcipher sockets with a 2000ms timeout and the peer acting after 300ms:
POLLOUT (full send buffer, drained by peer) via poll(), epoll_wait()
and select(), and POLLIN (0-byte MSG_MORE, completed by peer) via
poll() and epoll_wait().  Without the patch all five hit the 2000ms
timeout (epoll_wait() returned 0); with the patch all five woke in
300-301ms with no kernel warnings.

Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
Tested-by: Guicai Ma <maguicai@kylinos.cn>

[1] https://lore.kernel.org/r/20261217133040.2983234-1-maguicai@kylinos.cn

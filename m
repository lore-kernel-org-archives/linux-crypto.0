Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806973;
	b=s2I2uooZzm2rblXramIIPVAB889PC/pxPaxLTr+kSC1A2S8VOjxnU1xFERNOQvIjocks
	 m++v81qVZRxz17yMeyi+c5zLz4qZ3QWLgZ3Sf5fGyuVO99+tsOV1hKpnaGwLPCYyRBpiH
	 TEYl62n8mhsA1O5csXdMNQC+4An+nelABwI8Geus50r+P81C8nppT9d/zRWKENQrb1Zp4
	 d7dHXH0vfPHq/PgA3tdwXrw3gq5nkUwe53Sro8DChPO13Pt2ertZW7OE8/5PLBlNio4rw
	 +nbJKJtpi93Ju8oqBqiA+ll9YNwyQ4rgFaHEMYwZxa5VT1Orx3bLiFHO8C366gPabyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806973;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=mYIdPa15kSLvJRuOT62Y3Fto8lkQM5MBc1ZuP/DnRq8=;
	b=g1LHJYZFVkpXggKbar4P7o9sQV2OTpniW+g0ZQhZG+xanzhj84vOpjGvW7Y3VJkPH27g
	 ys9f3xLQrvLs1Vps4G24rhWRWXQP/hYkI/eYZvSAahOH5Do6oWI35DCeDFcYuVttGXxCa
	 4W4u9kBP31Md/859OeQcxdMCG342Yi9oUfsDSWqUFJMD6PSvYSLgUmyNilCgDeBByP4Pq
	 RMKts+g9ZUCwk53SmOOdKoZgh/Fnufx3lAoeJ50nKwE2AjgBqHl1B5e72y9jpNLVbzVmp
	 pLZaMEgmpZ10hDJONok+gfMgCwTJNUg0S2UuFMloCSzrRha/U9SaYA7KcMRgo+ElStg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OHGL0sF4;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3035C606A31D;
	Wed,  9 Dec 2026 09:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3035C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OHGL0sF4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796806973; x=1828342973;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=mYIdPa15kSLvJRuOT62Y3Fto8lkQM5MBc1ZuP/DnRq8=;
  b=OHGL0sF4AsSBncUgyQdqMaP4CjrHNpS9+Gnz9al3fuV2zn6R56LVMym3
   ViKJ+ulcWUxpTlr+kZomHVVx8Aj+0jI8HPqoQUCJdYx/7KIi7R6uBD0I7
   YO6wNKT9flaFct3pJ/xlfnnnT3m1Bt5JOKPMyA9eWH4raNFALWZAOMkea
   Me3EbZHhPwIioKST7Qr5F/SLMEuxHDgv22e7111EWF4tOASrgNHAHS2nR
   zAFKIIrKY+ojigVbBjyFJ1BbEzFhhwicBWxMii1AMEeSfuOy1+MDXcAdF
   J5uhr0FgSlrebmZIf9Wj3oekVXjhy5D94Z3L3uEu46KYd8ZhQVaM/gbe8
   A==;
X-CSE-ConnectionGUID: p0jwDQHKTBa1bY0ma/luXA==
X-CSE-MsgGUID: vP0MrsUHTMK4nixjSZZYxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5780785"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5780785"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 01:02:51 -0800
X-CSE-ConnectionGUID: BhfAPM2tRUmxyBtptwCDbg==
X-CSE-MsgGUID: SbizeycYRSqq3d00MqYJpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15240277"
Received: from yufei-super-server.sh.intel.com ([10.239.92.104])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 01:02:47 -0800
From: Fei Yu <fei.yu@intel.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: linux-crypto@vger.kernel.org,
	Kristen Accardi <kristen.c.accardi@intel.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	"David S . Miller" <davem@davemloft.net>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: iaa - Only set cache control when the device supports it
Date: Wed,  9 Dec 2026 17:08:33 +0800
Message-ID: <20261209090833.883776-1-fei.yu@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130071327.3120126-1-fei.yu@intel.com>
References: <20261130071327.3120126-1-fei.yu@intel.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Nov 30, 2026 at 03:13:27PM +0800, Fei Yu wrote:
> iaa_crypto sets IDXD_OP_FLAG_CC in every compress, decompress and
> verify descriptor. Cache control is optional: GENCAP bit 2 (Cache
> Control Support (Memory), cache_control_mem) tells whether the device
> accepts CC=1. The IAA on Nova Lake does not advertise it (GENCAP
> 0x671f00801f1411), and fails each descriptor with status 0x11 (invalid
> flags) and invalid_flags 0x100, so no request is ever offloaded:
[...]
> Fixes: 2ec6761df889 ("crypto: iaa - Add support for deflate-iaa compression algorithm")
> Cc: stable@vger.kernel.org

Hi Herbert,

Gentle ping on this one. Without it iaa_crypto does not work at all on
Nova Lake: the device rejects every descriptor, so nothing is
offloaded. Devices that support cache control, such as Sapphire
Rapids, see no change.

It is tagged for stable. Could it go in for 7.5, or through
crypto-2.6 as a fix?

Thanks,
Fei

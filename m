Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795906612;
	b=WWOw6dbtY9GPbX15bAbPtOo+iJgJ7FWACVxVREAtyiD/80JLkJzhvxsDRJt/Hyi+QY3w
	 zfpCY/Ee2qZ9+Elq6whBdPRF1YxHrowuHakJCrjpagX50EsQzqeoaJrQ9vX2tPgDZubpB
	 UIROATuAdaoCJFMe43PShqI54BCr73BxPqJxtUHypald0b0yLZc/xvdMTSc24O8Ld12Nu
	 Mtz3AqSY1o5w+qISG3Ayt7EiTTP7oSbyTiRPgUbhKb8XrGY5zYVN2TGs20/nn6NsvjGyn
	 iBJmlxh1x1oOIyvk8qaqGRIyDdFRKoPZ0gx9LRw/NWFIEVE+pOscmSiHdlMRiK4HkjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795906612;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=PrfmFBlDz6EY18m2Bzis1bd2ZyRB7P7WtXV95eKPZTE=;
	b=QF/q6tVbGGn9uKy3U2OEDri00Bf5IpXtoK8mM+JGh5soaTqL/06i317VpoLDfZvqC0Wn
	 b25kaPsdAL97/4OeAmJY1y4y/3ViB2oP7qK5SHkax9VbdEDWkq+Bj+4Wfz6IyH7s2eULN
	 A0pQXkQEuQoKRldgT+bK9AZ34wgki9ZmWW9YjC2YhHY1y5p0F5oIYHR+D3VE4pljTFixa
	 cO2rZCeTrNKNcBXxfiK8C1ZlmO/OGDdBN5m8/VtMZKNa+dTBFhPN/KLij3fEJaKzG9MmS
	 HttrDlQgLtIWTZuZnFE2p9V0u3QWzrVDjpoTCAeDu5EMA2GKiSbG2A6uxUB5YsbvRtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kAnjZzAd;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D50606A321
	for <linux-crypto@vger.kernel.org>; Sat, 28 Nov 2026 22:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D50606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kAnjZzAd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795906612; x=1827442612;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=YmAM8DPVDPiSseJHqY2BQQ/6BoS2j/2YgCd8Du9wm/k=;
  b=kAnjZzAdtPRZwvct8hU3jLi9mF0SP3KjSVI0RxU3oARzFTJ5t1km9X2R
   gqdU/e5zLXhFSgX2rgAUCSgs+I2mjsmQbD5aNpbXt9jr1tB1W+0roCkmC
   9os/tBEAcAtlZOwDBm9a4r6loO6r1CDYQgHspzQLgF9zXgpKkaSKXuihm
   UHYv5AQo8mGcYT7LHnVb5rT3bJIIQ5WfyJvEiaVbGOqfSjJjhl0Nmlecs
   wEVPu5BEN2kWT7x8XcQjqdudRS8g70szCqiHYolY0HVRb3G07IHtVxUEs
   872UOyWQvnBASvf/fiYfI5lLO3KX1tSL9mYCEc7sH3ZDkULgKwXhKhnSK
   A==;
X-CSE-ConnectionGUID: MjPoFKnWQyKnw7/ojv5hmg==
X-CSE-MsgGUID: AOPIDEgTTSejuQdqFZ/frg==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4731586"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4731586"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 14:56:51 -0800
X-CSE-ConnectionGUID: o/gyq5NVR/u6T2vRnOf4Jg==
X-CSE-MsgGUID: MnNXQpomRRGHmVTG3KHX9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="13228519"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa010.fm.intel.com with ESMTP; 28 Nov 2026 14:56:49 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXRLa-00000001Y6d-16NP;
	Sat, 28 Nov 2026 22:56:46 +0000
Date: Sun, 29 Nov 2026 06:56:22 +0800
From: kernel test robot <lkp@intel.com>
To: Shreesh Adiga <16567adigashreesh@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Demian Shulhan <demyansh@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-crypto@vger.kernel.org
Subject: Re: [PATCH v3] lib/crc: arm64: Add NEON PMULL+EOR3 crc64_nvme
 implementation
Message-ID: <20261129063529.AZFzOOq7-lkp@intel.com>
References: <20261127165747.512950-1-16567adigashreesh@gmail.com>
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
In-Reply-To: <20261127165747.512950-1-16567adigashreesh@gmail.com>

Hi Shreesh,

kernel test robot noticed the following build errors:

[auto build test ERROR on next-20261126]
[cannot apply to linux-review/Shreesh-Adiga/lib-crc-arm64-Add-NEON-PMULL-EOR3-crc64_nvme-implementation/20261114-172745 ebiggers/crc-next v7.4-rc4 v7.4-rc3 v7.4-rc2 linus/master v7.4-rc4]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Shreesh-Adiga/lib-crc-arm64-Add-NEON-PMULL-EOR3-crc64_nvme-implementation/20261127-222739
base:   next-20261126
patch link:    https://lore.kernel.org/r/20261127165747.512950-1-16567adigashreesh%40gmail.com
patch subject: [PATCH v3] lib/crc: arm64: Add NEON PMULL+EOR3 crc64_nvme implementation
config: arm64-randconfig-1001-20261128 (https://download.01.org/0day-ci/archive/20261129/20261129063529.AZFzOOq7-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129063529.AZFzOOq7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129063529.AZFzOOq7-lkp@intel.com/

All errors (new ones prefixed by >>):

   /tmp/ccHTYrFm.s: Assembler messages:
>> /tmp/ccHTYrFm.s:251: Error: selected processor does not support `eor3 v4.16b,v18.16b,v19.16b,v4.16b'
>> /tmp/ccHTYrFm.s:268: Error: selected processor does not support `eor3 v5.16b,v17.16b,v18.16b,v5.16b'
>> /tmp/ccHTYrFm.s:278: Error: selected processor does not support `eor3 v2.16b,v0.16b,v17.16b,v2.16b'
>> /tmp/ccHTYrFm.s:288: Error: selected processor does not support `eor3 v1.16b,v16.16b,v17.16b,v0.16b'
>> /tmp/ccHTYrFm.s:315: Error: selected processor does not support `eor3 v2.16b,v2.16b,v0.16b,v4.16b'
>> /tmp/ccHTYrFm.s:328: Error: selected processor does not support `eor3 v0.16b,v1.16b,v4.16b,v0.16b'
>> /tmp/ccHTYrFm.s:346: Error: selected processor does not support `eor3 v2.16b,v4.16b,v5.16b,v2.16b'
   /tmp/ccHTYrFm.s:359: Error: selected processor does not support `eor3 v0.16b,v1.16b,v4.16b,v0.16b'
>> /tmp/ccHTYrFm.s:375: Error: selected processor does not support `eor3 v0.16b,v0.16b,v1.16b,v2.16b'
>> /tmp/ccHTYrFm.s:392: Error: selected processor does not support `eor3 v0.16b,v1.16b,v2.16b,v0.16b'
>> /tmp/ccHTYrFm.s:423: Error: selected processor does not support `eor3 v0.16b,v1.16b,v0.16b,v2.16b'
>> /tmp/ccHTYrFm.s:450: Error: selected processor does not support `eor3 v0.16b,v0.16b,v2.16b,v1.16b'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
